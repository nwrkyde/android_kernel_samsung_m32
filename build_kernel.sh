#!/bin/bash
set -eo pipefail

ROOT=$(pwd)
OUT=$ROOT/out
CLANG=$ROOT/toolchain/clang/host/linux-x86/clang-r383902/bin/clang
CROSS=$ROOT/toolchain/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-androidkernel-

export ARCH=arm64 ANDROID_MAJOR_VERSION=r

test -f AnyKernel3/anykernel.sh || { echo "AnyKernel3 folder is missing from the repo"; exit 1; }

args=(
  -C "$ROOT" O="$OUT"
  CROSS_COMPILE="$CROSS"
  CC="$CLANG"
  CLANG_TRIPLE=aarch64-linux-gnu-
  PYTHON=python2
  KCFLAGS=-w
  LOCALVERSION=
  CONFIG_SECTION_MISMATCH_WARN_ONLY=y
)

make "${args[@]}" m32_defconfig
make "${args[@]}" -j"$(nproc)"

VERSION=$(make -s -C "$ROOT" kernelversion | tr . _)
COMMIT=$(git rev-parse --short=12 HEAD)
STAMP=$(TZ=Asia/Jakarta date +%Y%m%d%H%M%S)
ZIP=$ROOT/AnyKernel3_${VERSION}_M325FV_${COMMIT}_${STAMP}.zip

cp "$OUT/arch/arm64/boot/Image" AnyKernel3/Image
(cd AnyKernel3 && zip -qr9 "$ZIP" . -x LICENSE README.md)
echo "Zip: $ZIP"
