
# Patched Version – WP Fusion Lite 3.48.4

## 1. Overview

WP Fusion Lite 3.48.4 includes additional security checks in the auto-login functionality.

The changes address the weaknesses identified in version 3.48.3, particularly cookie validation and unsafe metadata cleanup.

## 2. Cookie Signature Validation

The patched implementation introduces HMAC-SHA256 signature validation.

It also uses `hash_equals()` to compare signatures securely.

**Security improvement:** Modified cookie data can be detected before it is trusted by the application.

## 3. User ID Validation

The patched version introduces checks for temporary user IDs.

It also verifies that a real WordPress account ID is not incorrectly treated as a temporary account.

**Security improvement:** A client-controlled ID cannot simply be assumed to represent a valid temporary auto-login account.

## 4. Safer Metadata Cleanup

The cleanup function now checks whether the supplied ID belongs to the expected temporary-user range.

If the ID fails this check, the function returns without performing the deletion.

**Security improvement:** Regular WordPress account metadata is protected from the broad cleanup behavior identified in version 3.48.3.

## 5. Before and After

| Security check | Version 3.48.3 | Version 3.48.4 |
|---|---|---|
| Cookie signature validation | Not identified | Added |
| User ID validation | Insufficient | Added |
| Real account ID protection | Insufficient | Added |
| Cleanup restrictions | Broad deletion | Temporary-user check |

## 6. Regression Test

The same test scenario was performed against both versions in a controlled local environment.

| Observation | 3.48.3 | 3.48.4 |
|---|---:|---:|
| Initial metadata rows | 15 | 15 |
| Metadata after test | 0 | 15 |
| Administrator privileges | Removed | Preserved |
| Dashboard access | Failed | Worked |

## 7. Conclusion

Version 3.48.4 introduces additional cookie validation, user ID checks, and metadata cleanup restrictions.

In the local regression test, these changes prevented the administrator metadata deletion observed in version 3.48.3.

*Note: This document describes changes identified during the source comparison. It does not claim that the vendor implemented these changes specifically in response to this research.*
