# TurkBuilder

Gym logger + leaderboard for Ryan and Doug. Runs as a home-screen app, works offline in the gym, and syncs to a free Supabase database so you can see each other's progress.

## Files

| File | What it is |
|---|---|
| `index.html` | The app |
| `config.js` | **The only file you edit** — your Supabase URL and key go here |
| `sw.js` | Offline support |
| `manifest.webmanifest`, `icon*.png`, `icon.svg` | App name and home-screen icon |
| `supabase-setup.sql` | Run once in Supabase to create the tables |

## Setup (about 15 minutes, no coding)

### 1. Supabase (the shared leaderboard)
1. Sign up free at supabase.com and click **New project**. Any name (e.g. `turkbuilder`), set a database password (save it somewhere), pick the region closest to you.
2. When the project is ready, open **SQL Editor → New query**, paste everything from `supabase-setup.sql`, and click **Run**. You should see "Success".
3. Open **Project Settings → API Keys**. Copy the **publishable** key (older projects call it the **anon public** key). Never use the secret / service_role key.
4. Copy the **Project URL** (looks like `https://abcdefghijk.supabase.co`) from the project's home page or Settings → Data API.

### 2. GitHub (hosting the app)
1. Sign up free at github.com.
2. Click **+ → New repository**. Name it `turkbuilder`, set it to **Public**, click **Create repository**.
3. Click **uploading an existing file**, drag in every file from this folder, then **Commit changes**.
4. Click `config.js` → the pencil (edit) icon → paste your URL and key between the quotes → **Commit changes**.
5. Go to **Settings → Pages**. Under *Build and deployment*, set Source to **Deploy from a branch**, Branch to **main** and **/ (root)**, then **Save**.
6. Wait a minute or two, refresh, and your link appears at the top: `https://YOUR-USERNAME.github.io/turkbuilder/`

### 3. Put it on your phones
- **iPhone:** open the link in **Safari** → Share → **Add to Home Screen**.
- **Android:** open the link in **Chrome** → ⋮ menu → **Install app** (or Add to Home screen).

Send Doug the same link. The status line under the header should say **Synced**.

## Updating the app later
Upload the changed files to the repo (same "Add file → Upload files"). Then edit `sw.js` and bump `VERSION` (e.g. `tb-v1` → `tb-v2`) so phones grab the new copy. Close and reopen the app once.

## Good to know
- Logs save on the phone first, so the gym's bad signal doesn't matter — they upload when you're back online.
- The Ryan / Doug picker isn't a password. Anyone who has your link could log as either of you; keep the link between you two.
- The Supabase key in `config.js` is visible in your public repo. That's what the publishable key is for, but it means someone who found it could edit your logs. Fine for two friends; don't store anything private in here.
