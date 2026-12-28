# RC1 validation record

Offline source checks, Ubuntu 24.04 x86-64, GCC 13, Python 3.12 and Lua 5.1, 2026-12-28.

* Prepared ten pinned server repositories from local Git objects. All 44 integration, ten baseline and eleven candidate hashes passed after patching. The prepared module matched the reference source, including AchievementSync.inl.
* Configured disconnected CMake and built the achievements static library serially. Its SHA-256 matched the reference build, db2f1cdb5d11a694a53e4b33fdcce4871c085d4756c4a0be6c8044616a9eb6ae. Other compiler environments may produce different binary hashes.
* Applied the client recipe to the pinned upstream export. All 25 source files matched the IF6-R2 reference byte for byte. Lua 5.1 syntax passed. The reference media inventory matched the upstream archive, which establishes provenance only. No media is included.
* Rendered and hash-checked all 265 local database inputs without an SQL connection.
* No fresh full server link, database import, Windows UI session, transport stress test or live gameplay validation in this release pass. Before runtime sign-off verify clean startup, sender controls, cold and warm synchronization, interruption recovery, persisted awards, clicks, combat, NPC interaction and rollback on disposable copies. Historical native crash reports including ERROR #132 remain unresolved.

Reproduce the internal manifest from a clean extracted root with GNU tools using the following command. Compare the output against SHA256SUMS without changing the release.

```bash
find . -type f ! -name SHA256SUMS -print0 | LC_ALL=C sort -z | xargs -0 sha256sum | cmp - SHA256SUMS
```

The archive sidecar covers the archive itself. Checksums detect changes and do not authenticate the publisher.
