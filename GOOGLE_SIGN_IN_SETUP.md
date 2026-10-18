# Enable Google sign-in for BitByte

The dashboard includes **Log in**, **Register**, and **Continue with Google**. Google sign-in is now enabled in the connected Supabase project. Use a web address and configure the allowed return URL to complete sign-in.

If clicking Google does not open Google, check [BitByte's Google provider settings](https://supabase.com/dashboard/project/pncbthhknmqbehtuvyny/auth/providers?provider=Google) and the return URLs described below. Opening `index.html` directly as a `file://` page cannot complete Google sign-in.

## Use the live BitByte website

The live website is **https://bitbyte-web.vercel.app/**. Its public files and authentication settings are configured separately: deploying `index.html` to Vercel does not update Supabase's login return addresses.

1. Open [Supabase → Authentication → URL Configuration](https://supabase.com/dashboard/project/pncbthhknmqbehtuvyny/auth/url-configuration).
2. Set **Site URL** to:

   ```text
   https://bitbyte-web.vercel.app/
   ```

3. Add both exact addresses to **Redirect URLs** and save. Keep any local development URLs you still use:

   ```text
   https://bitbyte-web.vercel.app/
   https://bitbyte-web.vercel.app/index.html
   ```

4. Open the **BitByte Web application** client in [Google Cloud → Google Auth Platform → Clients](https://console.cloud.google.com/auth/clients). Add this **Authorized JavaScript origin**:

   ```text
   https://bitbyte-web.vercel.app
   ```

5. Its **Authorized redirect URI** must remain the Supabase callback:

   ```text
   https://pncbthhknmqbehtuvyny.supabase.co/auth/v1/callback
   ```

6. Save, start a new login from the live BitByte address, and check that it returns to the same website. Test an email verification or password reset link too; those also depend on **Site URL**.

If login opens **http://localhost:3000**, correct the Supabase settings above and start a fresh login. That address refers to the visitor's own computer. If Google shows **redirect_uri_mismatch**, check the callback in step 5. If Google shows a testing or access restriction, check the Google app's **Audience** and add the tester's account or publish the app for general use.

For Vercel updates, publish the latest `index.html` at the root of the static site; its QR encoder is embedded. Keep backup HTML, SQL, setup guides, and the local launcher outside that public folder. Redeploy after updating the file. Changing the HTML does not update the Supabase or Google settings above.

## If Google opens but sign-in does not return to Vercel

If the browser shows **DNS_PROBE_FINISHED_NXDOMAIN** for `quiet-sun-1138.bitbyte-site.workers.dev`, the login has returned to the old Cloudflare domain. Update Supabase’s **Site URL** and **Redirect URLs** to the Vercel values above. Adding this old hostname to Vercel is not required.

- Make sure the **Site URL** and both **Redirect URLs** above use `bitbyte-web.vercel.app`, rather than the previous Cloudflare address or localhost. These settings must be changed in the Supabase dashboard; they cannot be changed by a public browser API key or by editing the SQL table setup.
- In Google Cloud, keep the Supabase callback as the authorized redirect URI. The Vercel address belongs in **Authorized JavaScript origins** and in Supabase’s return URL settings.
- Start a fresh sign-in from **https://bitbyte-web.vercel.app/** after saving the settings. A session on another domain does not automatically sign this domain in.
- If Google denies access, check the Google OAuth app’s Audience/test-user settings. If the provider returns an error to BitByte, the updated page shows it inside the sign-in dialog.

## Open BitByte locally

Google sign-in can be tested while the project is still in development. Public hosting is not required.

If you already use **VS Code Live Server**, open its HTTP address in an external browser such as Chrome or Safari and keep using that same address. For example, if VS Code opens `http://127.0.0.1:5500/index.html`, add exactly that URL to Supabase's **Redirect URLs** and use `http://127.0.0.1:5500` as the Google client's **Authorized JavaScript origin**. The app uses your current hostname, port, and page path automatically. A file tab or a VS Code preview using a custom protocol cannot receive the Google callback.

Use the launcher below if you need a local server:

1. Double-click `start-bitbyte.command` in this project folder. It starts a local web server; keep its Terminal window open while using BitByte.
2. Open **http://localhost:5500/index.html** in your browser.
3. In [Supabase → Authentication → URL Configuration](https://supabase.com/dashboard/project/pncbthhknmqbehtuvyny/auth/url-configuration), add **http://localhost:5500/index.html** to **Redirect URLs**. If you also use the site's root address, add **http://localhost:5500/**. For local development without a live website, set **Site URL** to **http://localhost:5500/index.html**.
4. In the Google Cloud web client's **Authorized JavaScript origins**, add **http://localhost:5500**. Its **Authorized redirect URI** stays **https://pncbthhknmqbehtuvyny.supabase.co/auth/v1/callback**.
5. Click **Log in → Continue with Google** from the local web address.

If you already have guest notes saved in the `file://` version, use **Export Backup** there before switching, then **Import Backup** into the local web version while signed out. Browser storage belongs to each origin, so the local file and the web address have separate guest notebooks.

If Supabase responds with **Unsupported provider: missing OAuth secret**, open your Google Cloud OAuth client and copy its **Client secret** into the Supabase Google provider's **Client Secret** field, then click **Save**. The provider needs both the client ID and the secret, even when the Google toggle is enabled. Enter the secret only in Supabase.

## Google OAuth setup

1. In [Google Cloud](https://console.cloud.google.com/auth/clients), configure the consent screen and create an OAuth client with application type **Web application**. Request only the basic `openid`, `email`, and `profile` permissions.
2. Add the website's origin to **Authorized JavaScript origins**. For local development, also add the exact origin you serve, such as `http://localhost:5500`.
3. Add this **Authorized redirect URI**:

   ```text
   https://pncbthhknmqbehtuvyny.supabase.co/auth/v1/callback
   ```

4. Open [BitByte's Google provider settings](https://supabase.com/dashboard/project/pncbthhknmqbehtuvyny/auth/providers?provider=Google) in Supabase. Enable Google and enter the Google client ID and client secret there. Keep the secret in Supabase; never put it in `index.html`.
5. In **Authentication → URL Configuration**, set **Site URL** to the live website. Add the exact page URL used by BitByte to **Redirect URLs**, including its path. For example, add `http://localhost:5500/index.html` if that is your local preview address. The app returns to its current origin and pathname after Google sign-in.
6. If Google's consent screen is in testing mode, add the accounts that will test the website as test users. Publish the Google app when it is ready for general use.
7. Serve BitByte over HTTP or HTTPS, open **Log in → Continue with Google**, and verify that Google returns to the dashboard and loads the account's notebook. Google sign-in cannot return to a `file://` page.

Google handles Gmail passwords on Google's page. The email form in BitByte uses a separate BitByte password, which can be created through **Register**. Signing in with Google does not automatically create a BitByte password; a Google user can use **Forgot password?** to set one through the email recovery flow.

Guest notebooks remain in the current browser. Signing in opens the account's cloud notebook; it does not replace an existing cloud notebook with guest data. Use **Export Backup** before switching if you want a portable copy of guest work. Account notebook access continues to use the row-level security policies in `dsa_v9_supabase_setup.sql`.

References: [Supabase Google sign-in setup](https://supabase.com/docs/guides/auth/social-login/auth-google), [OAuth browser API](https://supabase.com/docs/reference/javascript/auth-signinwithoauth), and [allowed redirect URLs](https://supabase.com/docs/guides/auth/redirect-urls).
