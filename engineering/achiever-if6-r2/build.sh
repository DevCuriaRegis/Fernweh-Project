#!/usr/bin/env bash
set -euo pipefail
umask 077
[[ $EUID != 0 && $# == 1 ]]
cd "$1"
[[ -f .prepared && ! -e build && ! -e dev-install ]]
export CC=gcc-13 CXX=g++-13
cmake -S core -B build -DFETCHCONTENT_FULLY_DISCONNECTED=ON -DFETCHCONTENT_SOURCE_DIR_ZLIB="$PWD/zlib" -DFETCHCONTENT_SOURCE_DIR_MODULES="$PWD/cmangos-modules" -DCMAKE_INSTALL_PREFIX="$PWD/dev-install" -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_FLAGS_RELEASE="-Og -DNDEBUG" -DBUILD_PLAYERBOTS=ON -DBUILD_AHBOT=OFF -DBUILD_EXTRACTORS=OFF -DBUILD_METRICS=OFF -DPCH=ON -DBUILD_MODULES=ON -DBUILD_MODULE_ACHIEVEMENTS=ON -DBUILD_MODULE_TRANSMOG=ON -DBUILD_MODULE_BARBER=ON -DBUILD_MODULE_DUALSPEC=ON -DBUILD_MODULE_TRAININGDUMMIES=ON
if [[ ${MODULE_ONLY:-0} == 1 ]]; then
    cd build
    nice -n 10 make -j1 -f src/modules/achievements/CMakeFiles/achievements.dir/build.make src/modules/achievements/libachievements.a
    sha256sum src/modules/achievements/libachievements.a
    exit 0
fi
nice -n 10 cmake --build build --parallel 1
cmake --install build
sha256sum dev-install/bin/{realmd,mangosd} > binaries.sha256
