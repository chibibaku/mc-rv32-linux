#!/usr/bin/env bash
set -euo pipefail

# WSL inherits Windows PATH entries containing spaces; Buildroot rejects them.
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

root=$(cd "$(dirname "$0")/.." && pwd)
cache=${MCVM_GUEST_CACHE:-$HOME/.cache/mcvm}
version=2026.08
src="$cache/buildroot-$version"
build="$cache/buildroot-rv32ima-linux612-out"
archive="$cache/buildroot-$version.tar.xz"

mkdir -p "$cache" "$build" "$root/build/guest"
if [[ ! -d $src ]]; then
    if [[ ! -s $archive ]]; then
        curl --fail --location --output "$archive.part" "https://buildroot.org/downloads/buildroot-$version.tar.xz"
        mv "$archive.part" "$archive"
    fi
    tar -xf "$archive" -C "$cache"
fi

# Buildroot 2026.08 does not propagate RISC-V's missing F extension to
# BR2_SOFT_FLOAT, so uClibc otherwise emits floating-point CSR instructions.
arch_config="$src/arch/Config.in.riscv"
if ! grep -q 'select BR2_SOFT_FLOAT if !BR2_RISCV_ISA_RVF' "$arch_config"; then
    perl -0pi -e 's/(config BR2_RISCV_ABI_ILP32\n\s*bool "ilp32"\n)/$1\tselect BR2_SOFT_FLOAT if !BR2_RISCV_ISA_RVF\n/ or die "RISC-V ABI config not found\n"' "$arch_config"
fi

# Configure Buildroot for the RV32IMA noMMU guest.
cat > "$build/mcvm_defconfig" <<'EOF'
BR2_riscv=y
BR2_riscv_custom=y
BR2_RISCV_ISA_RVM=y
BR2_RISCV_ISA_RVA=y
BR2_RISCV_32=y
BR2_RISCV_ABI_ILP32=y
# BR2_RISCV_USE_MMU is not set
BR2_KERNEL_HEADERS_VERSION=y
BR2_DEFAULT_KERNEL_VERSION="6.12"
BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
BR2_STATIC_LIBS=y
BR2_PACKAGE_BUSYBOX=y
EOF

make -C "$src" O="$build" BR2_DEFCONFIG="$build/mcvm_defconfig" defconfig
for option in BR2_riscv_custom BR2_RISCV_ISA_RVI BR2_RISCV_ISA_RVM BR2_RISCV_ISA_RVA BR2_RISCV_ABI_ILP32 BR2_SOFT_FLOAT BR2_BINFMT_FLAT BR2_KERNEL_HEADERS_VERSION BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12; do
    grep -qx "$option=y" "$build/.config"
done
grep -qx 'BR2_DEFAULT_KERNEL_VERSION="6.12"' "$build/.config"
for option in BR2_RISCV_ISA_RVF BR2_RISCV_ISA_RVD BR2_RISCV_ISA_RVC BR2_RISCV_USE_MMU; do
    ! grep -qx "$option=y" "$build/.config"
done

make -C "$src" O="$build" -j"${MCVM_JOBS:-8}" busybox
[[ $(head -c 4 "$build/target/bin/busybox") == bFLT ]]
cp "$build/target/bin/busybox" "$root/build/guest/busybox"

links=("$build"/build/busybox-*/busybox.links)
[[ ${#links[@]} == 1 && -f ${links[0]} ]] || { echo 'Expected one generated BusyBox applet list' >&2; exit 1; }
cp "${links[0]}" "$root/build/guest/busybox.links"

printf 'BusyBox built at %s\n' "$root/build/guest/busybox"
