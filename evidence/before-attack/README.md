# Before the Test (3.48.3)

**The tested version.** The Plugins page of the lab shows WP Fusion Lite 3.48.3 installed and active. Browser details are covered for privacy.

![Plugins page showing WP Fusion Lite version 3.48.3](08-plugin-version-3.48.3.png)

**The required setting.** "Allow URL Login" is turned on. It is off by default.

![Allow URL Login enabled in the WP Fusion settings](01-allow-url-login-on.png)

**The starting state.** Both lab accounts, including the target `victimadmin` (user ID 2), are administrators.

![Users list showing two administrators](02-users-list-before.png)

**Logging in before the test.** `victimsiteowner` (user ID 1) logs in on the lab login page, `http://127.0.0.1:8089/wp-login.php`. The address works only on the lab computer. Browser details are covered for privacy.

![WordPress login page of the local lab, filled in for victimsiteowner](04-login-page-victimsiteowner.png)

**Full access before the test.** After logging in, `victimsiteowner` can open the Users page (`/wp-admin/users.php`). Both accounts have the Administrator role.

![Users page with its address, showing both accounts as administrators](05-users-list-before-full-url.png)

**The second administrator.** `victimadmin` (user ID 2) logs in on the same page, in a separate private browser window.

![WordPress login page of the local lab, filled in for victimadmin](06-login-page-victimadmin.png)

**The same access for both.** `victimadmin` can also open the Users page (`/wp-admin/users.php`) before the test. Both accounts have the Administrator role.

![Users page seen by victimadmin, showing both accounts as administrators](07-users-list-before-victimadmin.png)

**The control request.** The same request without the `wpf_contact` cookie returns a normal page (HTTP 200). In the control tests, no metadata changed. The request path is covered on purpose.

![Request without a cookie and its HTTP 200 response](03-control-request-no-cookie.png)
