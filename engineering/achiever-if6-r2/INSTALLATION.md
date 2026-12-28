# IF6-R2 — installation guide (incomplete engineering preview)

This guide describes the recovered workflow, not an install-ready release. Patch 00 and the client delta are **not provided here**. Do not invent replacements or run these commands on production. The owner's Forge gameplay testing was on the privately integrated build; see [validation](VALIDATION.md) for separate offline checks.

## 1. Obtain exact authorized inputs

Use Ubuntu 24.04 x86-64, GCC/G++ 13, Bash, CMake, GNU patch, Python 3.12 and the packages in [packages](packages). Work as a regular user in an isolated test environment. Acquire only server dependencies from the pinned revisions; review their own licenses.

```bash
git clone https://github.com/DevCuriaRegis/Fernweh-Project.git
cd Fernweh-Project/engineering/achiever-if6-r2
sha256sum -c SHA256SUMS
set -euo pipefail
umask 077
P=$PWD
work=$(mktemp -d "$HOME/achiever.XXXXXXXX")
mirror="$work/inputs"
while read -r dest rev repo; do
  [[ $dest != Achiever ]] || continue
  git init --bare -q "$mirror/$repo"
  git -C "$mirror/$repo" fetch --no-tags --depth=1 "https://github.com/$repo" "$rev"
  git -C "$mirror/$repo" update-ref refs/heads/pinned "$rev"
done < "$P/REVISIONS.txt"
```

## 2. Server preparation and build — blocked for a fresh public install

The recovered workflow checks all ten server commits, places the module framework in both required locations, normalizes the PlayerBots CMake line endings, applies Patch 00 at core, checks 44 integration and ten achievement baseline postimages, then applies Patches 01 and 02 from core/src with -p1 and zero fuzz. Eleven final postimages must match [candidate.sha256](candidate.sha256). Do not stack another Patch 02. [prepare.sh](prepare.sh) is a reference until Patch 00 is available.

**STOP here if the integration prerequisite is missing.** Only with a separately authorized byte-exact prerequisite and a matching isolated working copy, the recovered procedure is:

```bash
# Patch 00 is not supplied by this repository. Do not run this until cleared.
test -f "$P/patches/00-integration.patch"
printf '%s  %s\n' 8542ef0104d90c563184ca021c5e02c0c5e4497d937e4792a0ed6bdf08c76438 "$P/patches/00-integration.patch" | sha256sum -c -
bash "$P/prepare.sh" "$mirror" "$work/server"
bash "$P/build.sh" "$work/server"
(cd "$work/server" && sha256sum -c binaries.sha256)
```

The build is disconnected, with local pinned dependencies and a private dev-install prefix. For a module-only smoke build use MODULE_ONLY=1 on a separate prepared tree. Do not redistribute combined binaries on the basis of this preview; their mixed-license compatibility has not been established.

## 3. Database and isolated runtime

Read [DATABASE.md](DATABASE.md). Use a disposable database and private service identity. Back up and test restoration before modifying anything. Never rerun the destructive achievement creation scripts over existing progress. Supply authorized matching local data; no dumps, textures, audio or game assets are provided.

Stage matching server binaries and configuration in a new location, restrict network access, start auth then world only after checking configuration and database prerequisites. Validate clean startup and normal gameplay with client synchronization disabled.

## 4. Client and acceptance

The modified client and downstream recipe are pending upstream permission: [Issue #8](https://github.com/celguar/Achiever/issues/8). Do not use this page as a complete client installation guide. Once distribution is cleared, verify all client source hashes, install into one addon folder using an authorized local baseline, perform origin validation with synchronization initially off, and check cold/warm synchronization, live awards, relog persistence and interruption recovery. The [engineering preview](../../docs/achiever-if6-r2-preview.md) describes the acceptance boundary.

## 5. Rollback

Stop new logins, flush saves, stop the test realm, retain diagnostics, and restore matching binaries and configurations. Restore changed databases only from verified backups into a separate empty instance, reconciling any newer writes. For client rollback, exit fully and restore the previous addon and matching local settings and saved variables. See [DATABASE.md](DATABASE.md) for detailed recovery.
