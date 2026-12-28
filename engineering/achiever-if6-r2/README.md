# Achiever IF6-R2 — server patch preview

**Partial engineering publication, 2026-12-28. Not a complete installer or a runtime-approved release.** These are two byte-exact patches extracted from the privately preserved experimental RC1. The integration prerequisite (Patch 00), client delta, database tooling and any media are not included in this publication while remaining licensing questions are reviewed.

## Pinned inputs

- CMaNGOS-TBC: [91bab52341719d77361a073c6e04b2dcee46f9f6](https://github.com/cmangos/mangos-tbc/tree/91bab52341719d77361a073c6e04b2dcee46f9f6).
- Achievement module: [70efae53ed1766b6d29153cf3706c57b7d068fef](https://github.com/flekz-games/cmangos-achievements/tree/70efae53ed1766b6d29153cf3706c57b7d068fef).
- Target client: 2.4.3 build 8606.

## Files and licensing

- [01-WorldSocket.patch](patches/01-WorldSocket.patch): downstream transport modifications to the five CMaNGOS core files with GPL-2.0-or-later headers. Fernweh-authored contributions to these files are authorized under GPL-2.0-or-later. Retain the original notices, upstream AUTHORS and [copyright statement](licenses/CMaNGOS-COPYRIGHT.md). [GPL v2 text](licenses/GPL-2.0.txt).
- [02-Achievements-IF5.patch](patches/02-Achievements-IF5.patch): downstream synchronization and lifecycle modifications to the GPLv3 achievement module, including AchievementSync.inl. Fernweh-authored module contributions are authorized under GPL-3.0-only. Retain upstream copyright and license notices. [GPL v3 text](licenses/GPL-3.0.txt).

Credit CMaNGOS/MaNGOS contributors and Flekz/flekz-games, celguar, TsAah and the achievement-module contributors. Curia Regis is responsible for the downstream modifications, recorded on 2026-12-28. The above grants apply only to rights held by the contributors; no license of proprietary game assets or code is asserted. These separate patches are not a distribution of a combined executable, and no conclusion is asserted about mixed-license integration or linking compatibility.

## Verification and installation boundary

Read the [integration preview](../../docs/achiever-if6-r2-preview.md). Verify the files against SHA256SUMS from this directory with `sha256sum -c SHA256SUMS`.

The private engineering candidate applied the integration prerequisite (00) to a fresh pinned server tree, then applied patches 01 and 02 with `-p1` from core/src in that order and zero fuzz. Do not apply these patches to a live server, to a random upstream checkout, or over a previously installed Patch 02. The prerequisite and exact baseline are not yet distributed here; the complete build and installation workflow is pending clearance. Preserve the original server, configuration, database backups and progress. Test on an isolated copy; never rerun destructive achievement SQL on existing progress.

Dev Curia reported independent offline patch preparation, byte-identical achievement static-library reproduction, client source reconstruction and 265 database preparation input checks. Full clean server linkage, disposable database import and rollback, client/runtime acceptance and historical native crash investigation remain outstanding. Owner gameplay observations on the Forge are not independent acceptance of this publication.

No production deployment is implied. No proprietary assets, complete inherited addon source, game datasets, private configuration, or later race/class modifications are supplied.

Curia Regis · Knowledge. Creation. Preservation.
