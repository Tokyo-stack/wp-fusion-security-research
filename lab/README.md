# Local Lab

A local WordPress site for studying WP Fusion Lite 3.48.3 and 3.48.4.

**Local use only.** Version 3.48.3 is vulnerable. Never put this site on the internet.
The attack request is intentionally not included.

## Requirements

Docker or Podman with Compose, Bash, and curl.

## Setup

1. Create your settings file, then change the passwords in `.env`:

   ```bash
   cp .env.example .env
   ```

2. Build the site with version 3.48.3:

   ```bash
   chmod +x *.sh
   ./setup.sh
   ```

   An error from `core is-installed` on the first run is normal.

3. Log in at http://127.0.0.1:8097/wp-admin/ as `victimsiteowner`, using `WP_ADMIN_PASS` from `.env`.
4. Go to **Settings > WP Fusion**. On the **Setup** tab, choose **Staging** as the CRM and save.
5. On the **Advanced** tab, turn on **Allow URL Login** and save.

## Check the accounts

```bash
./check.sh
```

This shows each user's role data and number of metadata rows.

## Switch to the fixed version

```bash
./setup.sh 3.48.4
```

## Compare the two versions

Test only on this lab, never on a website you do not own or have permission to test.

Finish setup steps 4 and 5 first. With both auto-login options off, the attack has no effect.

| Step | 3.48.3 | 3.48.4 |
|---|---|---|
| `./check.sh` before the test | `victimadmin` has 15 rows, administrator | Same |
| `./check.sh` after a forged-cookie request | 0 rows, `MISSING` | 15 rows, administrator |
| Log in as `victimadmin` (`VICTIM_PASS` in `.env`) | `/wp-admin/` is denied | Works normally |

Row counts may differ slightly with other WordPress versions.

The request itself is not provided. The [root cause analysis](../docs/root-cause-analysis.md) explains how the bug works.

### Reset between tests

Rebuild the site so that both versions start from the same state. This deletes the lab site and its data:

```bash
docker compose down -v
./setup.sh          # or: ./setup.sh 3.48.4
```

Then repeat setup steps 4 and 5, because the rebuild erases the plugin settings.

## Stop or delete

```bash
docker compose stop      # stop, keep the site
docker compose down -v   # delete this lab site and its data
```
