# Try Fernweh Website v0.3.0

This is a local build check. It requires no game database, SMTP account or running realm.

On Ubuntu 24.04 with Git, Python 3.12 and PyMySQL installed, run the following in a fresh working directory.

```sh
git clone --branch v0.3.0 --depth 1 https://github.com/DevCuriaRegis/Fernweh-Website.git
cd Fernweh-Website
FERNWEH_CONFIG="$PWD/community/example.toml" python3 community/prepare.py site
python3 community/smoke.py
```

Check that both Python commands exit successfully. If either fails, capture the failing step and a redacted error message for an [installation report](../CONTRIBUTING.md). The generated pages are templates. Serve the connected portal through WSGI.

## Connect a test realm

1. Read the [versioned installation instructions](https://github.com/DevCuriaRegis/Fernweh-Website/blob/v0.3.0/docs/install.md) before applying any migration. Use a private test installation and back up the databases.
2. Compare your schema with the [compatibility notes](components.md). Configure your own domain, realm name and credentials outside the checkout.
3. With synthetic accounts, verify a character search, guild link, realm status and sign-out. Check which staff and bot characters appear publicly.
4. Review registration and outbound mail separately. Both start disabled. Character recovery only records eligibility checks.

[Back to the project](../README.md)
