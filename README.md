# WP Fusion Lite: Unauthenticated User Metadata Deletion

![Platform](https://img.shields.io/badge/Platform-WordPress-blue)
![Affected Version](https://img.shields.io/badge/Affected-3.48.3-red)
![Tested Fixed Version](https://img.shields.io/badge/Fixed%20in-3.48.4-green)
![Research](https://img.shields.io/badge/Type-Security%20Research-orange)

> **Using WP Fusion Lite? Update to version 3.48.4 or later.** If you cannot update yet, turn off both **Allow URL Login** and **Form Auto Login** under Settings > WP Fusion > Advanced. In local testing of 3.48.3, the attack had no effect with both options off.

## Summary

WP Fusion Lite 3.48.3 trusts an unsigned cookie, `wpf_contact`, in its auto-login feature. A visitor without an account can put any WordPress user ID in that cookie and make the plugin delete all metadata of that user.

WordPress stores roles in user metadata, so an administrator targeted this way loses all administrator access. Logging in again does not restore it. I reproduced this in an isolated local lab. The same test had no effect on version 3.48.4.

## Details

| Attribute | Details |
|---|---|
| Product | WP Fusion Lite (WordPress plugin) |
| Vulnerable version tested | 3.48.3 |
| Fixed version tested | 3.48.4, released 27 December 2026 |
| Component | Auto-login, `includes/class-auto-login.php` |
| Weakness types | [CWE-639](https://cwe.mitre.org/data/definitions/639.html), [CWE-565](https://cwe.mitre.org/data/definitions/565.html) |
| Account needed | None |
| Required setting | Allow URL Login or Form Auto Login enabled (both are off by default) |
| Demonstrated impact | Administrator loses role and dashboard access |

## Root cause

1. **Unsigned cookie.** The plugin reads the user ID from the cookie without checking that the plugin created it.
2. **Cleanup too broad.** `clear_auto_login_metadata()` deletes every metadata row of that user, not only temporary auto-login data.
3. **Wrong order.** The cleanup runs before the contact ID is checked against the database.

More in the [root cause analysis](docs/root-cause-analysis.md) and [execution flow](docs/execution-flow.md).

## Results

The same test was run on both versions against a local administrator account.

| Check | 3.48.3 | 3.48.4 |
|---|---|---|
| Metadata rows before | 15 | 15 |
| Request without the cookie | No change | No change |
| Metadata rows after the forged cookie | **0** | 15 |
| Administrator role | **Removed** | Kept |
| `/wp-admin/` after a new login | **HTTP 403** | Works |

| Before (3.48.3) | After (3.48.3) |
|---|---|
| ![Users list before the test, two administrators](evidence/before-attack/02-users-list-before.png) | ![Users list after the test, victimadmin has no role](evidence/after-attack/01-users-list-after.png) |

All screenshots and results are in [`evidence/`](evidence/).

## The fix in 3.48.4

- The cookie is signed with HMAC-SHA256 and checked with `hash_equals()`.
- Only temporary user IDs are accepted, never the ID of a real account.
- The cleanup function refuses to run on real accounts.

More in the [patch analysis](docs/patch-analysis.md).

## Limits

- Tested only in a local lab, on versions 3.48.3 and 3.48.4. Other versions and WP Fusion Pro were not tested.
- No password disclosure, account takeover or remote code execution was demonstrated or is claimed.
- The exact attack request is left out on purpose, to give site owners time to update.

## Repository contents

| Folder | Contents |
|---|---|
| [`docs/`](docs/) | Root cause, execution flow, [impact](docs/impact-analysis.md), patch analysis and [testing method](docs/testing-methodology.md) |
| [`source-analysis/`](source-analysis/) | Notes on the [vulnerable](source-analysis/vulnerable-version.md) and [patched](source-analysis/patched-version.md) code |
| [`evidence/`](evidence/) | Screenshots and test results |
| [`lab/`](lab/) | Files to build the same local test site |

## Disclosure and disclaimer

The vendor's changelog describes 3.48.4 as a security release covering issues reported through Wordfence and Patchstack and issues found in the vendor's own audit. The fix was released before I submitted a report, so I claim no credit for it and no CVE.

This research is for education and defense. All testing was done on systems under my control. Do not test websites you do not own or have permission to test.

**Researcher:** [Tokyo-stack](https://github.com/Tokyo-stack)
