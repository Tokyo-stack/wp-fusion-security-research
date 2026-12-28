
# Execution Flow

## 1. Overview

This document explains how the vulnerability in WP Fusion Lite 3.48.3 was triggered and how the behavior changed in version 3.48.4.

The issue involved the `wpf_contact` cookie and the `clear_auto_login_metadata()` function.

## 2. Vulnerable Flow (3.48.3)

The following steps describe the behavior observed in the local test environment:

1. An HTTP request arrives with a modified `wpf_contact` cookie.
2. `start_auto_login()` decodes the cookie and stores its values.
3. The auto-login process continues through `maybe_end()`, `end_auto_login()`, and `doing_wpf_auto_login()`.
4. `clear_auto_login_metadata()` receives the supplied user ID.
5. The function retrieves and deletes all metadata associated with that ID.
6. The target administrator's capability metadata is removed.

**Result:** The administrator loses privileges and cannot access the WordPress dashboard, even after a fresh login in the tested environment.

## 3. Execution Diagram

```mermaid
flowchart TD
    A["HTTP Request"] --> B["Modified wpf_contact cookie"]
    B --> C["start_auto_login()"]
    C --> D["maybe_end()"]
    D --> E["end_auto_login()"]
    E --> F["doing_wpf_auto_login()"]
    F --> G["clear_auto_login_metadata()"]
    G --> H["All user metadata deleted"]
    H --> I["Administrator privileges removed"]
```

## 4. Root Cause

The application accepts client-controlled cookie data without sufficient integrity validation before it reaches a destructive operation.

Additionally, the cleanup function deletes all metadata for the supplied user ID instead of limiting deletion to temporary auto-login metadata.

The cleanup occurs before the `contact_id` is validated against the database.

## 5. Patched Flow (3.48.4)

The source comparison identified these security improvements:

- HMAC-SHA256 signature validation.
- Signature verification using `hash_equals()`.
- Temporary user ID validation.
- Checks to prevent real WordPress accounts from being treated as temporary accounts.
- Restricted metadata cleanup.

**Result:** In the same controlled test, the administrator's metadata remained intact and dashboard access continued to work.

## 6. Test Comparison

| Observation | 3.48.3 | 3.48.4 |
|---|---:|---:|
| Initial metadata rows | 15 | 15 |
| Metadata after test | 0 | 15 |
| Administrator privileges | Removed | Preserved |
| Dashboard access after fresh login | Failed | Worked |

## 7. Conclusion

WP Fusion Lite 3.48.3 allowed untrusted cookie data to reach an overly broad metadata cleanup operation. This resulted in the removal of administrator metadata in the local test.

Version 3.48.4 introduced additional validation and cleanup safeguards that prevented the same tested behavior.
