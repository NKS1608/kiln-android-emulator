#!/bin/bash
# Builds Kiln's guest kernel with KernelSU built in (KernelSU.swift downloads the result; DECISIONS "Root with KernelSU").
# The kernel must be the image's own, byte for byte in everything but KernelSU: the image's kernel has CONFIG_RUST=y and the Rust
# binder (binder.impl=rust on its command line), so it is built here with the Android tree's prebuilt clang 21, Rust 1.88 and
# pahole (a kernel built with Ubuntu's clang 18 and no Rust booted but SurfaceFlinger died: "HWC did not hotplug").
# Run in the image build's container as root, with the Android tree at /work (read-only), this directory at /in and an output
# directory at /out:
#   docker run --rm -u root -e OUT=Kiln-KernelSU-v3.3.2.Image -v kiln-ksu-src:/k2 -v /srv/kiln-android/work:/work:ro \
#     -v $PWD:/in -v $PWD/out:/out kiln-android bash /in/build.sh
# NOKSU=1 builds the same kernel without KernelSU (to tell a build difference from KernelSU's). Output: /out/$OUT
# kernel has CONFIG_RUST=y and the Rust binder), with KernelSU built in. Output: /out/$OUT
set -euo pipefail
KSU=${KSU:-v3.3.2}
S=/work/src
P=$S/prebuilts
export PATH=$P/kernel-build-tools/linux-x86/bin:$P/clang/host/linux-x86/clang-r563880c/bin:$P/rust/linux-x86/1.88.0/bin:$P/clang-tools/linux-x86/bin:$PATH
apt-get update -qq >/dev/null 2>&1; apt-get install -y -qq curl >/dev/null 2>&1  # pahole 1.25, as the image build's kernel config records
T=/k2/tree
if [ ! -d $T/.git ]; then mkdir -p /k2 && cp -a $S/kernel/virt/virtio $T; fi
cd $T
rm -rf KernelSU drivers/kernelsu
if [ -e .git ]; then git checkout -q -- . ; fi
if [ "${NOKSU:-}" != 1 ]; then
  apt-get update -qq >/dev/null 2>&1 && apt-get install -y -qq curl >/dev/null 2>&1 || true
  curl -LSs "https://raw.githubusercontent.com/tiann/KernelSU/main/kernel/setup.sh" | bash -s "$KSU"
fi
M="make -s -j$(nproc) O=/k2/out ARCH=arm64 CC=clang LD=ld.lld LLVM=1 CLANG_TRIPLE=aarch64-linux-gnu- KBUILD_BUILD_USER=kiln KBUILD_BUILD_HOST=kiln RUST_LIB_SRC=$P/rust/linux-x86/1.88.0/lib/rustlib/src/rust/library"
mkdir -p /k2/out
cp $S/out/target/product/virtio_arm64only/obj/KERNEL_OBJ/.config /k2/out/.config
# the repo tool left no git here: the release the image build got from git (-g<commit>) is written out
sed -i -E 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION="-4k-g4f6bf47200d9"/; s/^CONFIG_LOCALVERSION_AUTO=y/# CONFIG_LOCALVERSION_AUTO is not set/' /k2/out/.config
if [ "${NOKSU:-}" != 1 ]; then echo "CONFIG_KSU=y" >> /k2/out/.config; fi
$M olddefconfig
diff <(grep -v '^#' $S/out/target/product/virtio_arm64only/obj/KERNEL_OBJ/.config | sort) <(grep -v '^#' /k2/out/.config | sort) || true
echo "release: $($M kernelrelease)"
$M Image
cp /k2/out/arch/arm64/boot/Image "/out/${OUT:-Image}"
ls -l /out
