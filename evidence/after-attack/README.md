# After the Test (3.48.3)

**The test request.** This request was sent to the local lab without a login, using a forged `wpf_contact` cookie for user ID 2. The server answered HTTP 200 and cleared the auto-login and WordPress login cookies. The request path and cookie value are covered on purpose.

![Forged-cookie request with sensitive parts covered, and the HTTP 200 response](03-attack-request-redacted.png)

**The metadata is deleted.** The same database check was run about one minute before and one minute after the request. `victimadmin` (user ID 2) went from 15 metadata rows to 0, and its `wp_capabilities` entry is missing. `victimsiteowner`, which was not targeted, kept all 19 rows. The computer name, folder path and dates are covered for privacy.

![Database check before and after: victimadmin drops from 15 rows to 0](04-metadata-rows-before-and-after.png)

**The role is gone.** `victimadmin` now has the role "None", and its display name is empty because that metadata was deleted too.

![Users list showing victimadmin with no role](01-users-list-after.png)

**Dashboard access is denied.** `victimadmin` can still log in, but `/wp-admin/` returns HTTP 403.

![WordPress message: Sorry, you are not allowed to access this page](02-admin-access-denied.png)

## Second request: the other administrator

**Other accounts are affected too.** About three minutes later, the request was repeated with user ID 1, `victimsiteowner`. The cookie differs only in the user ID. The request path and cookie value are covered on purpose.

![Second forged-cookie request, for user ID 1, with sensitive parts covered](05-second-request-user-1-redacted.png)

**Both administrators are wiped.** The same database check was run three times: before the first request, after the first request, and about three minutes after the second request. The last check shows 0 metadata rows and a missing `wp_capabilities` entry for both accounts. This left the site with no working administrator. The computer name, folder path and dates are covered for privacy.

![Three database checks: both administrators end with 0 metadata rows](06-metadata-rows-both-administrators.png)

## Separate test: attack from the browser

This is a separate run of the same attack on 3.48.3, done in a browser instead of a request tool. Here, `victimsiteowner` (user ID 1) was attacked first.

**Setting the forged cookie.** The attacker opens the public home page without logging in. The browser console first shows no cookies (`""`). The attacker then sets a forged `wpf_contact` cookie for user ID 1. No account or password is needed. The cookie contents are covered on purpose.

![Browser console on the public home page, with the forged cookie contents covered](07-browser-cookie-user-1-redacted.png)

**The administrator is logged out.** After the attack, `victimsiteowner` sees "Your session has expired" on the Users page. WordPress keeps login sessions in user metadata, so deleting the metadata also ends the session. The list behind the message was loaded before the attack, so it still shows the old roles. Browser details are covered for privacy.

![Session expired message shown to victimsiteowner on the Users page](08-session-expired-victimsiteowner.png)

**Logged in, but without permissions.** `victimsiteowner` can still log in with the same password, and the name still appears at the top right. The admin bar no longer shows the administrator items "New", "WP Fusion" and comments, which are visible in the [Users page from before the attack](../before-attack/05-users-list-before-full-url.png). Browser details are covered for privacy.

![Home page after the attack, with victimsiteowner logged in and a reduced admin bar](09-logged-in-without-permissions.png)

**The other administrator sees the change.** `victimadmin`, not yet attacked in this run, opens the Users page. `victimsiteowner` now has the role "None" and an empty name. The number of administrators has dropped from 2 to 1. The [same page before the attack](../before-attack/07-users-list-before-victimadmin.png) shows both as administrators.

![Users page seen by victimadmin, showing victimsiteowner with no role](10-users-list-victimsiteowner-no-role.png)

**The second administrator is blocked too.** The attack was then repeated for `victimadmin` (user ID 2). After logging in again, `victimadmin` is refused on the dashboard (`/wp-admin/index.php`) with "Sorry, you are not allowed to access this page."

![Dashboard access denied for victimadmin, with the page address visible](11-victimadmin-access-denied.png)

**Both administrators end up the same way.** `victimadmin` is still logged in, and the name appears at the top right. The admin bar no longer shows "New", "WP Fusion" and comments, which are visible in the [Users page from before the attack](../before-attack/07-users-list-before-victimadmin.png).

![Home page after the attack, with victimadmin logged in and a reduced admin bar](12-victimadmin-without-permissions.png)
