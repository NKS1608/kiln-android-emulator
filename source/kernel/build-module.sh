#!/bin/bash
# Builds an out-of-tree module of this directory (kiln_cpufreq, v4l2loopback) for the guest kernel (LineageOS android_kernel_virt_virtio at
# 4f6bf47200d9, release 6.12.81-4k-g4f6bf47200d9), for the Android 12L image, whose kit loads it (the 16 image builds them inside its
# kernel build). Usage: kernel/build-module.sh <module>. Same environment as
# kernel/virt_wifi/build.sh: the kiln-kernel-build image, the kernel tree in the Docker volume kiln-kernel-src, and config.gz and
# vmlinux.symvers of the guest kernel in $KILN_KERNEL (default $KILN_DEV_ROOT/kiln-kernel).
# Output: $KILN_KERNEL/<module>.ko
set -euo pipefail
. "$(cd "$(dirname "$0")/../scripts" && pwd)/kiln-env.sh"
MOD=${1:?module directory, e.g. kiln_cpufreq}
S="$(cd "$(dirname "$0")" && pwd)"/"$MOD"
KK="${KILN_KERNEL:-$KILN_DEV_ROOT/kiln-kernel}"
rm -rf "$KK/$MOD-src"; mkdir -p "$KK/$MOD-src"
cp "$S"/*.c "$S"/*.h "$S/Kbuild" "$KK/$MOD-src/" 2>/dev/null || cp "$S"/*.c "$S/Kbuild" "$KK/$MOD-src/"
docker image inspect kiln-kernel-build >/dev/null 2>&1 || docker build -q -t kiln-kernel-build -f "$S/../../Dockerfile" "$S/../.."
docker volume create kiln-kernel-src >/dev/null
docker run --rm -e MOD="$MOD" -v kiln-kernel-src:/k -v "$KK":/kk kiln-kernel-build bash -c '
set -euo pipefail
T=/k/tree M="make -s ARCH=arm64 LLVM=1"
if [ ! -d $T/.git ]; then
  mkdir -p $T && cd $T && git init -q
  git fetch -q --depth 1 https://github.com/LineageOS/android_kernel_virt_virtio 4f6bf47200d9cf735e65cad80823295d2141982c
  git checkout -q FETCH_HEAD
fi
cd $T
if [ ! -f Module.symvers ] || ! cmp -s <(gzip -dc /kk/config.gz) .config.kiln; then
  gzip -dc /kk/config.gz > .config; cp .config .config.kiln
  $M olddefconfig; $M -j"$(nproc)" modules_prepare
  cp /kk/vmlinux.symvers Module.symvers
fi
rel=$($M kernelrelease); [ "$rel" = 6.12.81-4k-g4f6bf47200d9 ] || { echo "kernel release is $rel" >&2; exit 1; }
rm -rf /k/$MOD && cp -r /kk/$MOD-src /k/$MOD
$M -C $T M=/k/$MOD modules
llvm-strip --strip-debug /k/$MOD/$MOD.ko
modinfo /k/$MOD/$MOD.ko | grep -E "^(vermagic|depends|parm):" | cut -c1-120
cp /k/$MOD/$MOD.ko /kk/$MOD.ko
'
echo "built: $KK/$MOD.ko"
