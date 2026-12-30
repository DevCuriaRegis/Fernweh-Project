# Release gates — 2026-12-28

**Update 2026-12-30:** Celguar [replied in issue #8](https://github.com/celguar/Achiever/issues/8#issuecomment-8164849325) on 2026-12-28 and personally supported publishing an operator-applied downstream client patch/delta. He does not hold exclusive rights to the inherited addon, so contributor rights and delta contents still require review. The module-framework provenance and combined-license issues for Patch 00 remain open. See [the current community installation status](COMMUNITY-INSTALL-STATUS.md).

Curia Regis has authorized licensing of its original downstream contributions. That authorization does not extend to inherited third-party work. This is a public engineering preview, not a complete release.

| Component | Status |
| --- | --- |
| Server Patch 01 | Published, GPL-2.0-or-later |
| Achievement Patch 02 | Published, GPL-3.0-only |
| Pinned revisions, input digests, build and database tooling | Published as reference and reproduction material; new tooling GPL-3.0-only |
| Integration Patch 00 | Preserved privately; recovered module framework hook provenance and mixed-license review pending |
| Client delta / modified addon | Preserved privately; [upstream permission requested](https://github.com/celguar/Achiever/issues/8) |
| Game-derived datasets and proprietary media | Excluded, not part of the public distribution |
| Full independent runtime acceptance | Pending; owner gameplay testing on Forge is recorded separately |

Patch 00 touches 44 paths: 34 core files with explicit GPL v2-or-later notices, two core build files without explicit per-file later-version grants (core root GPLv2), six module build files with GPL v2-or-later notices, and two module files without per-file notices (respective module root GPLv3). The recovered overlay includes module framework wiring whose original provenance needs to be traced. These target-file license observations do not establish rights to every added line or compatibility for a combined executable.

Preserve exact original candidate and checksums privately, retain upstream notices and authorship, and independently verify a clean install and rollback before promoting a final public release. Do not distribute third-party client code until permission is established; no implied grant is claimed. 
