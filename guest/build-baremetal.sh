#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/build/baremetal"
flags=(--target=riscv32-unknown-elf -march=rv32ima_zicsr_zifencei -mabi=ilp32
    -nostdlib -fuse-ld=lld -Wl,-Ttext=0x80000000 -Wl,--no-relax)

mkdir -p "$out"
clang "${flags[@]}" "$root/guest/baremetal.S" -o "$out/baremetal.elf"
clang "${flags[@]}" -Wl,--oformat=binary "$root/guest/baremetal.S" -o "$out/baremetal.bin"
clang "${flags[@]}" -DMCVM_QEMU_REFERENCE "$root/guest/baremetal.S" -o "$out/reference.elf"
