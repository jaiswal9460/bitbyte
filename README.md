# BitByte

A personal DSA preparation notebook built as a static web application.

[Live website](https://bitbyte-web.vercel.app/)

## Features

- Organize questions by topic and track solved, unsolved, important, and revision states.
- Write problem statements, source code, and rich-text notes with image attachments.
- Save learning resources and import or export notebook backups.
- Use a local guest notebook or sign in to a private Supabase cloud notebook.
- Switch between light and dark themes on desktop and mobile.
- Restore the current page after refresh and recover unsynced cloud edits.

## Run locally

No build or npm installation is required. From this directory, run:

```sh
python3 -m http.server 5500 --bind 127.0.0.1
```

Open [http://localhost:5500/index.html](http://localhost:5500/index.html). On macOS, you can also double-click `start-bitbyte.command`.

Guest work stays in the browser for the current site address. Export a backup before moving to a different address or browser.

## Authentication and database

Run `dsa_v9_supabase_setup.sql` once in your Supabase project's SQL editor to create the notebook table and its account ownership policies. The HTML contains the public project URL and publishable key; configure these for your own Supabase project when reusing the application.

Follow [GOOGLE_SIGN_IN_SETUP.md](GOOGLE_SIGN_IN_SETUP.md) for Google OAuth and allowed return URLs. For the current live site, configure Supabase's Site URL as `https://bitbyte-web.vercel.app/` and allow both that address and `https://bitbyte-web.vercel.app/index.html` as redirect URLs.

## Deployment

Publish `index.html` and the `assets/` directory with a static host such as Vercel. Keep SQL, setup documents, local launchers, backup HTML, notebook exports, and generated ZIP files out of the public web root. Git's ignore rules control repository contents, so configure the host's published output separately.

Supabase sign-in and cloud saving require a network connection. The code editor uses Monaco from a CDN and provides a basic editor fallback. Attachments are stored inside the notebook JSON.

## Project files

| File | Purpose |
| --- | --- |
| `index.html` | Application UI, logic, and embedded QR encoder |
| `assets/` | Supporting image and vendor assets |
| `dsa_v9_supabase_setup.sql` | Database table and row-level security policies |
| `GOOGLE_SIGN_IN_SETUP.md` | Live and local authentication setup |
| `start-bitbyte.command` | Local macOS server launcher |
