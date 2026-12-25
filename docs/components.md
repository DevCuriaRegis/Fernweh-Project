# Components and compatibility

| Component | Availability | How it connects |
| --- | --- | --- |
| [Fernweh Website](https://github.com/DevCuriaRegis/Fernweh-Website/tree/v0.3.0) | v0.3.0 | Python portal, HTML templates, MariaDB views and account procedures |
| [CMaNGOS‑TBC](https://github.com/cmangos/mangos-tbc) | Independent upstream | Operator supplies a compatible realm and databases |
| Fernweh server extensions and AddOns | Planned distribution | Each pairing needs an explicit core revision, schema and client interface |
| Voice service and website presence | Planned | Optional service with operator-controlled public visibility |
| Launcher and deployment tools | Planned | Future tooling should identify component versions and verify downloads |

## Website baseline

The v0.3.0 installation guide targets Ubuntu 24.04, Python 3.12, PyMySQL, Gunicorn, Caddy and MariaDB 10.11. The target game version is 2.4.3 build 8606. The portal, auth, characters and world schemas share one MariaDB instance. Use one realm per characters schema.

The website reads saved character state. A character may need to log out before changes appear. Public search is separate from private account views. Review visible characters and local data catalogs before launch.

## Release boundary

The live Chronicle editor, interactive Talent Calculator and expanded class and race guides are examples of work beyond the original v0.3.0 package. Check each component’s tagged release before relying on a feature. A combined release will need a tested version list and instructions for upgrading and rolling back each component independently.
