#!/usr/bin/env bash
# Fernweh IF6-R2 RC1, 2026-12-28. Proposed GPL-3.0-only for new tooling.
set -euo pipefail
umask 077
export LC_ALL=C GIT_ALLOW_PROTOCOL=file
k=$(cd "$(dirname "$0")" && pwd)
[[ $EUID != 0 && $# == 2 ]] || { echo 'Run as a regular user: bash prepare.sh LOCAL_MIRROR NEW_TREE'; exit 1; }
mirror=$(realpath -e "$1")
(cd "$k"; sha256sum --quiet -c SHA256SUMS)
mkdir -- "$2"
cd "$2"
while read -r dest rev repo; do
    [[ $dest != Achiever ]] || continue
    git init -q "$dest"
    git -C "$dest" config core.autocrlf false
    git -C "$dest" fetch --quiet --no-tags --depth=1 "file://$mirror/$repo" "$rev"
    git -C "$dest" checkout -q --detach "$rev"
    test "$(git -C "$dest" rev-parse HEAD)" = "$rev"
done < "$k/REVISIONS.txt"
cd core
mkdir -p src/modules/modules
cp -a ../cmangos-modules/. src/modules/modules/
sed -i 's/\r$//' src/modules/PlayerBots/CMakeLists.txt
patch --binary --batch --forward -F0 -p1 < "$k/patches/00-integration.patch"
cp src/modules/modules/CMakeLists.txt ../cmangos-modules/
sha256sum --quiet -c "$k/INTEGRATION.sha256"
cd src
sha256sum --quiet -c "$k/FERNWEH-ACHIEVEMENTS-BASE.sha256"
test ! -e modules/achievements/src/AchievementSync.inl
patch --batch --forward -F0 -p1 < "$k/patches/01-WorldSocket.patch"
patch --batch --forward -F0 -p1 < "$k/patches/02-Achievements-IF5.patch"
sha256sum --quiet -c "$k/candidate.sha256"
touch ../../.prepared
