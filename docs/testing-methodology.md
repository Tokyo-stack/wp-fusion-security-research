
# Testing Methodology

## 1. Objective

The purpose of this test was to investigate the auto-login functionality in WP Fusion Lite 3.48.3 and determine whether untrusted cookie data could affect WordPress user metadata.

The same test was repeated against version 3.48.4 to verify whether the behavior was prevented.

## 2. Test Environment

Testing was performed in a controlled local WordPress environment.

| Component | Details |
|---|---|
| Plugin | WP Fusion Lite |
| Vulnerable version | 3.48.3 |
| Comparison version | 3.48.4 |
| Target account | Local administrator |
| Target user ID | 2 |
| Testing type | Controlled security testing |

## 3. Test Conditions

Before testing:

- The target administrator account was created.
- The account's metadata was recorded.
- The relevant auto-login feature was enabled.
- The WordPress requester was not authenticated.
- The same test conditions were maintained for both plugin versions.

## 4. Testing Procedure

The following checks were performed:

1. Record the administrator's initial metadata.
2. Send a request without the relevant cookie to establish a baseline.
3. Repeat the test with the modified `wpf_contact` cookie.
4. Check the target account's metadata.
5. Verify whether administrator privileges remain.
6. Attempt a fresh login and check dashboard access.
7. Repeat the same procedure using version 3.48.4.

## 5. Results

| Test | 3.48.3 | 3.48.4 |
|---|---|---|
| Initial metadata rows | 15 | 15 |
| Request without cookie | No change | No change |
| Test with modified cookie | Metadata deleted | Metadata preserved |
| Metadata after test | 0 | 15 |
| Administrator privileges | Removed | Preserved |
| Dashboard after fresh login | Failed | Worked |

## 6. Evidence Collection

The following evidence should be included in the repository after removing sensitive information:

- Initial administrator metadata.
- Results after the test request.
- Administrator role before and after testing.
- Dashboard access comparison.
- Relevant source-code differences between both versions.

Screenshots should be stored in the `evidence/` directory.

## 7. Safety and Limitations

- All tests were conducted in a local lab.
- No unrelated production systems were targeted.
- Test credentials and session information should not be published.
- The results represent the tested environment and plugin versions.

## 8. Conclusion

The testing confirmed that the modified-cookie scenario deleted administrator metadata in version 3.48.3 but did not produce the same result in version 3.48.4.

This comparison provided a controlled way to examine the vulnerability and verify the observed security improvements.
