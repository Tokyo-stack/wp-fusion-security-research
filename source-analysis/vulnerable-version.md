
# Vulnerable Version – WP Fusion Lite 3.48.3

## 1. Affected File

`includes/class-auto-login.php`

The issue was identified in the auto-login cookie handling and metadata cleanup logic.

## 2. Cookie Handling

The `start_auto_login()` function reads the `wpf_contact` cookie and decodes its JSON content.

The relevant code identified during source review:

```php
if ( ! empty( $_COOKIE['wpf_contact'] ) ) {
    $contact_data = json_decode(
        wp_unslash( $_COOKIE['wpf_contact'] ),
        true
    );

    if ( ! empty( $contact_data ) ) {
        $this->auto_login_user = array_map(
            'sanitize_text_field',
            $contact_data
        );
    }
}
```

**Problem:** The values are sanitized, but their authenticity is not verified through a cryptographic signature.

## 3. Metadata Cleanup

The main issue is in `clear_auto_login_metadata()`.

The function retrieves every metadata entry associated with the supplied user ID and deletes them.

```php
$meta = $wpdb->get_col(
    $wpdb->prepare(
        "SELECT umeta_id FROM $wpdb->usermeta WHERE user_id = %d",
        $user_id
    )
);

foreach ( $meta as $mid ) {
    delete_metadata_by_mid( 'user', $mid );
}
```

**Problem:** The deletion is not limited to temporary auto-login metadata. It can also remove important WordPress account information, including administrator capabilities.

## 4. Why This Is Vulnerable

Two problems contribute to the finding:

- Client-controlled cookie data is accepted without sufficient integrity validation.
- The cleanup function deletes all metadata associated with the supplied user ID.

During testing, cleanup occurred before the `contact_id` was validated against the database.

## 5. Observed Impact

In the local test environment:

- The target administrator initially had 15 metadata entries.
- After the test, all 15 entries were deleted.
- Administrator privileges were removed.
- Dashboard access remained unavailable after a fresh login.

## 6. Summary

WP Fusion Lite 3.48.3 contains an unsafe relationship between cookie processing and metadata cleanup. Untrusted cookie data can influence a destructive operation that is broader than the temporary auto-login functionality requires.

**Source file:** `includes/class-auto-login.php`

**Tested version:** `3.48.3`

**Comparison version:** `3.48.4`

*Note: Code excerpts are based on the earlier source review. Verify them against the original 3.48.3 source archive before publication.*
