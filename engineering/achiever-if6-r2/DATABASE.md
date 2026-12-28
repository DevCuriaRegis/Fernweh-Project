# Database prerequisites and recovery

Use only authorized database inputs. No game records or SQL dumps are supplied. database-order.tsv lists local output name, logical schema, SHA-256 of executable bytes and operator source path. The pinned core and TBC-DB supply the versioned inputs. The server stack also expects PlayerBots, achievements, barber, dualspec, trainingdummies and transmog schemas.

**Existing compatible installation** — skip imports. Check world.db_version for required_s2496_01_mangos_mask_widen and content_0156_CDB-4947_dalaran_watcher. Check realmd_db_version, character_db_version and logs_db_version for required_s2474_01_realmd_joindate_datetime, required_s2493_01_characters_playerbot_saved_data_drop and required_s2433_01_logs_anticheat respectively. Reconcile any missing tables on an isolated clone first.

**Adding the module to a matching stack** — back up first and confirm that all eight tables below are absent. From core/src/modules/achievements/sql/install use world/01_world_data.sql, world/02_world_update.sql and world/03_world_locales.sql in numeric order on world. Then use characters/characters.sql on characters. The first and fourth scripts DROP existing tables. The update deletes selected criteria. Never rerun on saved progress. No achievement SQL goes to auth or logs.

**New empty instance** — run `python3 "$P/database.py" "$work/server" "$work/fresh"`. Only proceed if VERIFIED exists. The local generator removes the sample account insert, expands gzip, generates the schema marker at step 170 and checks 265 hashes. Three base inputs, 238 ordered world steps and 24 extension scripts include the four achievement steps at 256–259. Do not apply them twice.

Use a private MariaDB option file restricted to the disposable instance. Set LAB_CNF to its absolute path. Confirm the host and absence of existing schemas before running this Bash example with a separate provisioning account. It creates databases and writes data. Do not use --force. If interrupted, preserve diagnostics and start over on a fresh instance.

```bash
set -euo pipefail
test -f "$work/fresh/VERIFIED"
db=(mariadb --defaults-extra-file="$LAB_CNF" --default-character-set=utf8mb4 --batch)
for d in auth chars logs world; do
  "${db[@]}" -e "CREATE DATABASE test_$d CHARACTER SET utf8mb4"
done
cd "$work/fresh"
while IFS=$'\t' read -r file schema digest source; do
  printf '%s  %s\n' "$digest" "$file" | sha256sum --quiet -c -
  "${db[@]}" "test_$schema" < "$file"
done < "$P/database-order.tsv"
```

Set the realm list entry, matching server RealmID, isolated address, world port and realmbuilds 8606. Verify no sample accounts. Use a dedicated loopback runtime identity with SELECT, INSERT, UPDATE and DELETE limited to these schemas. The tested PlayerBots setup also used table-scoped CREATE for ai_playerbot_zone_level. Keep provisioning privileges separate.

Check achievement_category_dbc, achievement_criteria_data, achievement_criteria_dbc, achievement_dbc, achievement_reward and achievement_reward_locale in world, plus character_achievement and character_achievement_progress in characters. The fresh reference had 1,988 definitions and 7,975 criteria before filtering, with empty character achievement tables.

## Recovery

Before any installation disconnect users cleanly, allow saves, stop world then auth and verify no remaining writers. Snapshot bin, etc, data, grants and service definitions. Dump all four schemas consistently, including triggers, routines and events. For the sample database names use a protected new directory and a privileged backup account.

```bash
umask 077
backup=$(mktemp -d "$HOME/realm-backup.XXXXXXXX")
mariadb-dump --defaults-extra-file="$LAB_CNF" --lock-all-tables --routines --events --triggers --hex-blob --databases test_auth test_chars test_logs test_world > "$backup/four.sql"
(cd "$backup" && test -s four.sql && sha256sum four.sql > SHA256SUMS)
```

Test restoration into an empty separate instance before proceeding. On failure stop new logins, save, stop both services and preserve any later writes. To isolate the module set Achievements.Enable = 0 and turn off client sync. To revert the backend restore the prior matched release and configuration together. Leave unchanged schemas intact. For changed data verify the backup checksum, import four.sql on an empty replacement instance using its own protected option file, restore matching grants, reconcile later writes and verify counts before switching. The uninstall scripts drop tables and cannot restore progress. Start the previous auth and world pair privately and confirm the prior roster and saved awards after relog.
