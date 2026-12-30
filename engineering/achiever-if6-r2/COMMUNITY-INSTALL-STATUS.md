# Community installation status and recovery plan

**Status (2026-12-30): NOT YET INSTALLABLE FROM THIS REPOSITORY ALONE.**

This directory contains verified public patches 01 and 02, pinned revisions, reference build/database tooling, and recovery guidance. It deliberately does **not** contain the required `patches/00-integration.patch` or the Achiever client delta. Thus a fresh clone of CMaNGOS-TBC cannot currently be patched into the Fernweh IF6-R2 build by following this repository alone. Do not represent the present tree as a complete installer, and do not guess or replace missing patches.

## What a complete reproducible release must supply

1. Exact pinned core `91bab52341719d77361a073c6e04b2dcee46f9f6`, module `70efae53ed1766b6d29153cf3706c57b7d068fef`, module framework and all dependencies in [REVISIONS.txt](REVISIONS.txt), plus permission and provenance notices.
2. Reviewed `00-integration.patch` applied to a pristine pinned source tree from the repository root, followed by [01-WorldSocket.patch](patches/01-WorldSocket.patch) and [02-Achievements-IF5.patch](patches/02-Achievements-IF5.patch) from `core/src`, with `patch -p1 -F0`. Check preimage/postimage digests against the published manifests. **Patch 00 remains withheld** pending framework-hook provenance and combined-license compatibility review.
3. Server build, isolated test installation, configuration, disposal-safe database initialization and rollback. Review [INSTALLATION.md](INSTALLATION.md) and [DATABASE.md](DATABASE.md); some achievement SQL drops existing progress tables. Never reapply it on a populated production realm.
4. The approved **downstream-only** source patch/delta applied by an operator to an independently obtained, legally authorized [celguar/Achiever](https://github.com/celguar/Achiever) TBC export at commit `e59ed06c2542786279ef65fa5dea9f05f0a5fe82`, preserving TsAah/celguar/all contributor notices. The client delta remains withheld until review confirms no inherited code or unauthorized media are redistributed.
5. Documented sender-origin configuration and clean gameplay acceptance: cold/warm sync, award persistence, relog, character switching, interruptions, native UI controls, and rollback. Prior private Forge gameplay testing and offline module reproduction are **not** an independent public clean-install pass.

## Actual public downloads

* [Patches 01 and 02](patches)
* [Reference source preparation](prepare.sh), [build](build.sh), [dependency pins](REVISIONS.txt)
* [Database prerequisites](DATABASE.md), [local preparation script](database.py), [ordered source inventory](database-order.tsv)
* [Release gates](RELEASE-GATES.md), [validation record](VALIDATION.md), and [integrity checks](SHA256SUMS)

`sha256sum -c SHA256SUMS` verifies byte-identical *candidate extracts* from this directory. That manifest does not cover subsequently authored explanatory Markdown. An incomplete patch set passing checksums does **not** mean installation is possible.

## Upstream permission update

In [celguar/Achiever issue #8](https://github.com/celguar/Achiever/issues/8), celguar replied on 2026-12-28 that he personally has no objection to publishing a downstream patch/delta and recommended an operator-supplied pinned baseline, original author attribution and separate licensing of wholly original changes. He expressly cannot grant blanket rights for TsAah or other contributors. The reply does **not** transfer GitHub repository ownership or grant DevCuriaRegis write access to the upstream repository.

**Preservation note:** The private IF6-R2 RC1 archive and withheld integration material are held by the project operator, not stored in this public GitHub tree. Source extraction and full publication remain subject to reviewing the actual private candidate; the code should not be reconstructed from this guide. No production server or private database needs modification to complete that audit.

Curia Regis · Knowledge. Creation. Preservation.
