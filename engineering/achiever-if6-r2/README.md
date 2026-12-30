# Achiever IF6-R2 — server patch preview

**Looking to install on a fresh CMaNGOS server?** Read [COMMUNITY-INSTALL-STATUS.md](COMMUNITY-INSTALL-STATUS.md) first. The required Patch 00 and client delta have **not** been published. Celguar personally supported a downstream-only delta in [issue #8](https://github.com/celguar/Achiever/issues/8), but this did not clear the separate integration-framework licensing review.

**Partial engineering publication, 2026-12-28. Not a complete installer or a runtime-approved release.** These are two byte-exact patches extracted from the privately preserved experimental RC1. The integration prerequisite (Patch 00), client delta and media are not included. Pinned dependency metadata, database tooling, build-script reference files, prerequisites and rollback instructions are now public. This is still an incomplete installation kit.

## Pinned inputs

- CMaNGOS-TBC: [91bab52341719d77361a073c6e04b2dcee46f9f6](https://github.com/cmangos/mangos-tbc/tree/91bab52341719d77361a073c6e04b2dcee46f9f6).
- Achievement module: [70efae53ed1766b6d29153cf3706c57b7d068fef](https://github.com/flekz-games/cmangos-achievements/tree/70efae53ed1766b6d29153cf3706c57b7d068fef).
- Target client: 2.4.3 build 8606.

## Files and licensing

- [01-WorldSocket.patch](patches/01-WorldSocket.patch): downstream transport modifications to the five CMaNGOS core files with GPL-2.0-or-later headers. Fernweh-authored contributions to these files are authorized under GPL-2.0-or-later. Retain the original notices, upstream AUTHORS and [copyright statement](licenses/CMaNGOS-COPYRIGHT.md). [GPL v2 text](licenses/GPL-2.0.txt).
- [02-Achievements-IF5.patch](patches/02-Achievements-IF5.patch): downstream synchronization and lifecycle modifications to the GPLv3 achievement module, including AchievementSync.inl. Fernweh-authored module contributions are authorized under GPL-3.0-only. Retain upstream copyright and license notices. [GPL v3 text](licenses/GPL-3.0.txt).

Credit CMaNGOS/MaNGOS contributors and Flekz/flekz-games, celguar, TsAah and the achievement-module contributors. Curia Regis is responsible for the downstream modifications, recorded on 2026-12-28. The above grants apply only to rights held by the contributors; no license of proprietary game assets or code is asserted. These separate patches are not a distribution of a combined executable, and no conclusion is asserted about mixed-license integration or linking compatibility.

## Installation documentation and reproducibility material

- [Installation and build guide](INSTALLATION.md) — exact pinned input acquisition, required patch order, checks, private test-only setup and rollback. **Do not execute the preparation step until the missing integration prerequisite is supplied and cleared.**
- [Database prerequisites and rollback](DATABASE.md) — read before any import. The [local database preparation tool](database.py) and [265-input order/hash table](database-order.tsv) contain no database dumps or game data.
- [Pinned revisions](REVISIONS.txt), [Ubuntu package list](packages), and [validation record](VALIDATION.md). The latter describes the original private RC1, not this public subset.
- [Reference preparation script](prepare.sh) and [build script](build.sh) are preserved for review; neither is a complete installer. New Fernweh tooling contributions are authorized under GPL-3.0-only, with the upstream notices retained. The proposal wording in the byte-exact preparation script is superseded by the owner's authorization on 2026-12-28.
- [Release gates and provenance](RELEASE-GATES.md), including [upstream Achiever permission request #8](https://github.com/celguar/Achiever/issues/8).

## Verification and installation boundary

Read the [integration preview](../../docs/achiever-if6-r2-preview.md). Verify the byte-exact candidate extracts listed in SHA256SUMS from this directory with `sha256sum -c SHA256SUMS`. The public subset manifest covers the preserved extracts, not the surrounding editorial documentation.

The private engineering candidate applied the integration prerequisite (00) to a fresh pinned server tree, then applied patches 01 and 02 with `-p1` from core/src in that order and zero fuzz. Do not apply these patches to a live server, to a random upstream checkout, or over a previously installed Patch 02. The prerequisite is not yet distributed here; the exact baseline hashes and dependency pins are available below. Use these only with a separately prepared, authorized, matching tree. The complete build and installation workflow remains pending clearance. Preserve the original server, configuration, database backups and progress. Test on an isolated copy; never rerun destructive achievement SQL on existing progress.

Dev Curia reported independent offline patch preparation, byte-identical achievement static-library reproduction, client source reconstruction and 265 database preparation input checks. Full clean server linkage, disposable database import and rollback, client/runtime acceptance and historical native crash investigation remain outstanding. Owner gameplay observations on the Forge are not independent acceptance of this publication.

No production deployment is implied. No proprietary assets, complete inherited addon source, game datasets, private configuration, or later race/class modifications are supplied.

Curia Regis · Knowledge. Creation. Preservation.
