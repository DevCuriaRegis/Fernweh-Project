# Fernweh Achiever integration — IF6-R2 engineering preview

The public repository still lacks Patch 00 and the client delta. [Community installation status and exact remaining gates](../engineering/achiever-if6-r2/COMMUNITY-INSTALL-STATUS.md) describes what a clean CMaNGOS server can and cannot install today. Celguar replied positively to [upstream issue #8](https://github.com/celguar/Achiever/issues/8) on 2026-12-28, recommending an operator-supplied pinned baseline plus a downstream patch/delta, while explicitly not granting rights on behalf of other contributors or transferring repository access.

**Status: partial server-patch preview.** [Download the two individually published GPL-covered server patches](../engineering/achiever-if6-r2/README.md). The complete experimental integration kit and client delta remain private pending further clearance. [Installation and database documentation, dependency pins and reference tooling](../engineering/achiever-if6-r2/INSTALLATION.md) are now available. [Upstream client permission request #8](https://github.com/celguar/Achiever/issues/8) is open; [remaining release gates](../engineering/achiever-if6-r2/RELEASE-GATES.md) are tracked separately. This is not a complete downloadable release or a production-approved installer.

## Compatibility and upstream credit

- Target: CMaNGOS-TBC, client 2.4.3 (build 8606), with the matching achievement module and Fernweh transport corrections. [CMaNGOS-TBC upstream](https://github.com/cmangos/mangos-tbc).
- Client AddOn: [celguar/Achiever](https://github.com/celguar/Achiever), branch `tbc`, baseline commit `e59ed06c2542786279ef65fa5dea9f05f0a5fe82` (as recorded in the private engineering handoff). Original author: TsAah. Baseline TOC version 0.2; internal version 0.0.2.0.
- Server side: earlier project research identified [flekz-games/cmangos-achievements](https://github.com/flekz-games/cmangos-achievements) as the candidate upstream. The recovered installed module pin is `70efae53ed1766b6d29153cf3706c57b7d068fef`, GPLv3, with a separate GPL-2.0-or-later CMake notice. Dev Curia independently reproduced the installed achievement static library byte-for-byte. The core pin is `91bab52341719d77361a073c6e04b2dcee46f9f6`.
- Fernweh's changes are downstream integration work, not authorship of either upstream project. Preserve the applicable license and attribution notices. The final package must exclude material that cannot be redistributed, including proprietary game assets and datasets.

## What changed

| Work item | Changes |
| --- | --- |
| Patch 01 (transport prerequisite) | Preserved accepted WorldSocket transport corrections; the subsequent achievement integration does not replace that baseline. |
| Phase I-F.5 / revised Patch 02 | Corrected achievement synchronization and lifecycle handling, bounded incoming work, validated server message origin, protected cache publication and character separation, and addressed server-side synchronization/progress handling. Removed automatic native action-bar modifications and native dropdown interference; made achievement alerts passive. |
| FW-ACH-001-R1 | Removed the unsupported 256-criteria-per-achievement cap while retaining validated section bounds. A 422-criteria achievement exposed the failure; offline replay subsequently passed 5,053 criteria and a 600-criteria synthetic fixture. Duplicate rejection, ordering, cache validation and atomic publication were retained. No server rebuild was necessary for R1. |
| FW-ACH-002 / IF6 | Restored a visible independent launcher button, preserving the `/ac` command. |
| FW-ACH-002-R2 / IF6-R2 | Integrated the achievements button between Talents and Quest Log while preserving Help and all native micro-menu controls. Reported uniform layout scale: 95.8%. Tooltip, click toggle and visual states restored. Reported 56 offline layout cases and 5,053 criteria replay checks passed. |

The owner reported successful gameplay achievement updates, retained achievements after relogging, and accepted the R2 button placement on the isolated Forge realm. Broad peer-origin, interruption, long-duration and independent clean-install acceptance are not established here. The expanded race/class work is a separate project and is not part of this preview.

## Intended complete package (not yet downloadable)

| Item | Purpose |
| --- | --- |
| `Achiever-IF6-R2-dev.zip` | Private engineering candidate, not yet reviewed for public redistribution |
| `02-Achievements-IF5.patch` | Revised server integration patch |
| Accepted Patch 01 and exact base revision | Required transport baseline and reproducible patch order |
| License/NOTICE, manifest, deployment and rollback instructions | Required before public distribution |

Reported private R2 archive SHA-256: `69478edbefb0c235edc642f9e6cf8dd4b8c9760215959ddc405f50a5933e08d2`. This checksum describes the original private archive, not a future audited public package.

## Installation sequence (for the future verified package)

1. Use an authorized matching client and an isolated CMaNGOS-TBC installation. Back up source, configuration, binaries and database state. Record exact revisions and schema.
2. Read the released build instructions and license notices. Apply the transport prerequisite and revised achievement patch to their specified base in the documented order; do not apply the replacement on top of the superseded Patch 02. Build and install matching server binaries with game services stopped; follow documented database prerequisites. Do not modify client integrity protections.
3. Verify the public archive's published SHA-256. Fully close the client, back up the existing Achiever directory and SavedVariables outside AddOns, then extract a single `Achiever` folder under `Interface/AddOns`. Do not leave a duplicate backup inside AddOns.
4. Start the lab realm; check server initialization and normal gameplay with synchronization off. Open the panel via its button or `/ac`. Use `/acsync` to inspect status.
5. Follow the release-specific server-origin verification procedure before configuring `Target.lua` for the operator's authorized realm. The candidate ships with synchronization and tracing off and no pinned origin. Do not copy another deployment's private settings or bypass sender checks.
6. Validate a complete cold synchronization, live achievements, progress and relog persistence, warm cache recovery, character switches, interrupted transfers, native menu behavior and normal gameplay. Stop on crashes or incorrect state.

Rollback: close the client, restore its previous AddOn/configuration and saved state; stop the server and restore the matching binaries/configuration per the release handoff. Never overwrite newer character progress with a stale database snapshot without explicit authorization.

## Release gate

Publish the reviewed source and patch set with exact upstream revisions, licenses, checksums, installation/rollback instructions and an independent Foundry installation result. Until the complete package is cleared and independently validated, **do not treat this page or the individual patch extracts as a complete installer or apply guessed patches**.

Curia Regis · Knowledge. Creation. Preservation.
