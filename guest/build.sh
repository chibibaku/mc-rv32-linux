#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cache=${MCVM_GUEST_CACHE:-$HOME/.cache/mcvm}
version=6.12
src="$cache/linux-$version"
build="$cache/linux-out"
out="$root/build/guest"
busybox=${MCVM_BUSYBOX:-$out/busybox}
busybox_links=${MCVM_BUSYBOX_LINKS:-${busybox}.links}

mkdir -p "$cache" "$build" "$out"
if [[ ! -f $busybox || ! -f $busybox_links ]]; then
    echo "BusyBox and its matching applet list are required: $busybox, $busybox_links" >&2
    echo "Run guest/build-busybox.sh first, or set MCVM_BUSYBOX and MCVM_BUSYBOX_LINKS." >&2
    exit 1
fi

if [[ ! -d $src ]]; then
    tarball="$cache/linux-$version.tar.xz"
    test -s "$tarball" || curl --fail --location --output "$tarball.part" \
        "https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$version.tar.xz"
    test -s "$tarball" || mv "$tarball.part" "$tarball"
    tar -xf "$tarball" -C "$cache"
fi

# Build a bFLT init program for the noMMU guest.
clang --target=riscv32-linux-gnu -march=rv32ima_zicsr_zifencei -mabi=ilp32 -c "$root/guest/init.S" -o "$build/init.o"
ld.lld -m elf32lriscv --oformat=binary -Ttext=0 "$build/init.o" -o "$build/init.bin"
# bFLT revision 4, fixed 64-byte header, position-independent text, no relocations.
perl -e '
    local $/;
    my $text = <>; my $end = 64 + length $text;
    print pack("a4N15", "bFLT", 4, 64, $end, $end, $end, 32768, $end, 0, 1, 0, (0) x 5), $text;
' "$build/init.bin" > "$build/mcvm-init"

# Describe the initramfs contents for the kernel build.
{
    echo "dir /dev 755 0 0"
    echo "nod /dev/console 600 0 0 c 5 1"
    echo "nod /dev/tty 666 0 0 c 5 0"
    echo "nod /dev/null 666 0 0 c 1 3"
    echo "dir /bin 755 0 0"
    echo "dir /proc 755 0 0"
    echo "dir /sys 755 0 0"
    echo "dir /tmp 1777 0 0"
    echo "file /init $build/mcvm-init 755 0 0"
    echo "file /bin/busybox $(realpath "$busybox") 755 0 0"

    # Put every applet in /bin, which is on the shell's default PATH.
    while IFS= read -r applet; do
        if [[ $applet != '[' && $applet != '[[' && ! $applet =~ ^[A-Za-z0-9_.+-]+$ ]]; then
            echo "Invalid applet: $applet" >&2; exit 1
        fi
        [[ $applet == busybox ]] || echo "slink /bin/$applet busybox 777 0 0"
    done < <(sed 's|.*/||' "$busybox_links" | LC_ALL=C sort -u)
} > "$build/initramfs.list"

export KBUILD_BUILD_TIMESTAMP='2024-11-17 00:00:00 UTC'
export KBUILD_BUILD_USER=mcvm KBUILD_BUILD_HOST=mcvm KBUILD_BUILD_VERSION=1
make_linux=(make -C "$src" O="$build" ARCH=riscv LLVM="${MCVM_LLVM:--18}")

# Configure and build the RV32 noMMU kernel.
"${make_linux[@]}" nommu_virt_defconfig
"$src/scripts/config" --file "$build/.config" \
    -d ARCH_RV64I -e ARCH_RV32I -d MMU -e RISCV_M_MODE -d SMP -d FPU -d RISCV_ISA_C \
    -d HZ_250 -e HZ_100 \
    -d RISCV_PROBE_UNALIGNED_ACCESS -e RISCV_EMULATED_UNALIGNED_ACCESS \
    -d VIRTIO -d VIRTIO_MENU -d VIRTIO_MMIO -d NET -d PCI -d BLOCK \
    -d RISCV_ISA_ZICBOM -d RISCV_ISA_ZICBOZ -d RISCV_ALTERNATIVE \
    -e BINFMT_FLAT -e SERIAL_8250 -e SERIAL_8250_CONSOLE -e SERIAL_OF_PLATFORM \
    -e BLK_DEV_INITRD -d INITRAMFS_COMPRESSION_GZIP -e INITRAMFS_COMPRESSION_NONE \
    --set-str INITRAMFS_SOURCE "$build/initramfs.list" \
    --set-str CMDLINE "earlycon=uart8250,mmio,0x10000000,115200n8 console=ttyS0,115200n8 rdinit=/init random.trust_bootloader=on" \
    -e CMDLINE_FORCE
"${make_linux[@]}" olddefconfig

for option in CONFIG_32BIT CONFIG_RISCV_M_MODE CONFIG_BINFMT_FLAT CONFIG_CLINT_TIMER CONFIG_INITRAMFS_COMPRESSION_NONE CONFIG_RISCV_EMULATED_UNALIGNED_ACCESS; do
    grep -qx "$option=y" "$build/.config"
done
! grep -qx 'CONFIG_RISCV_PROBE_UNALIGNED_ACCESS=y' "$build/.config"

"${make_linux[@]}" -j"${MCVM_JOBS:-8}" Image
cp "$build/arch/riscv/boot/Image" "$build/vmlinux" "$out/"
cp "$build/.config" "$out/linux.config"

dtc -I dts -O dtb -o "$out/mcvm.dtb" "$root/guest/mcvm.dts"

# Fresh host entropy lets Linux initialize its random generator even when the
# guest clock is deterministic. Set MCVM_RNG_SEED to 64 hex digits for tests.
seed=${MCVM_RNG_SEED:-$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')}
[[ $seed =~ ^[[:xdigit:]]{64}$ ]] || { echo 'MCVM_RNG_SEED must be 64 hex digits' >&2; exit 1; }
seed_bytes=()
for ((i=0; i<64; i+=2)); do seed_bytes+=("${seed:i:2}"); done
fdtput -t bx "$out/mcvm.dtb" /chosen rng-seed "${seed_bytes[@]}"
