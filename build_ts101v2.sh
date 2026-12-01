#! /bin/sh

set -eux

make clean

make -j build_type=bootloader model=TS101_v2
rm -rf build/*.o build/*.d
make -j build_type=runtime model=TS101_v2
rm -rf build/*.o build/*.d
