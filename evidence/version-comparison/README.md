# Version Comparison

Target: `victimadmin` (user ID 2), a local administrator with 15 metadata rows.

## 3.48.3

| Test | Rows before | Rows after | Administrator role |
|---|---:|---:|---|
| Control: feature on, no cookie | 15 | 15 | Kept |
| Control: feature on, forged cookie, session not ended | 15 | 15 | Kept |
| Control: both features off, forged cookie | 15 | 15 | Kept |
| Allow URL Login on, forged cookie (3 runs) | 15 | 0 | Removed |
| Only Form Auto Login on, forged cookie | 15 | 0 | Removed |

## 3.48.4

| Test | Rows before | Rows after | Administrator role |
|---|---:|---:|---|
| Allow URL Login on, forged cookie | 15 | 15 | Kept |

The 3.48.4 results were recorded as row counts and login checks. No screenshots were taken for that version.
