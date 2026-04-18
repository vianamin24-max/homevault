# HomeVault — Setup Guide

A private shared finance tracker for two people. PIN-protected, no subscription needed.

---

## Step 1 — Put files on GitHub

1. Go to [github.com](https://github.com) and sign in (or create a free account)
2. Click **New repository** (top right, green button)
3. Name it `homevault` — set it to **Public** (required for free GitHub Pages)
4. Click **Create repository**
5. On the next screen, click **uploading an existing file**
6. Drag and drop **all the files and folders** from this zip:
   - `index.html`
   - `css/` folder
   - `js/` folder
   - `.github/` folder
7. Click **Commit changes**

---

## Step 2 — Enable GitHub Pages

1. In your repository, go to **Settings** → **Pages** (left sidebar)
2. Under **Source**, select **GitHub Actions**
3. Save — GitHub will automatically deploy your site in about 1 minute
4. Your URL will be: `https://YOUR-USERNAME.github.io/homevault`

Share this URL with your husband — you both bookmark it and you're done!

---

## Step 3 (Optional but recommended) — Connect Supabase for real sync

Without Supabase, data only saves to whichever browser last used the app.
With Supabase, you both see the same data from any device.

### Create a free Supabase account

1. Go to [supabase.com](https://supabase.com) → **Start your project** (free)
2. Create a new project (pick any name and region)
3. Wait ~2 minutes for it to spin up

### Set up the database

1. In your Supabase dashboard, go to **SQL Editor** → **New query**
2. Paste the contents of `supabase_setup.sql` and click **Run**

### Get your keys

1. Go to **Project Settings** → **API**
2. Copy:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **anon / public** key — the long `eyJ...` string

### Connect the app

1. Open HomeVault in your browser, enter your PIN
2. Go to **Settings** → **Supabase Connection**
3. Paste your URL and anon key
4. Click **Save & Connect**

Both of you do this once — after that, all data syncs automatically.

---

## First-time use

1. Open the app, enter the default PIN: **1234**
2. Go to **Settings** → set your names and change the PIN to something you both know
3. Start adding expenses, savings goals, and shared bills!

---

## FAQ

**Is my data private?**
Yes. The PIN protects the app. Supabase data is protected by your project's API key — only your app can read/write it.

**What if I forget the PIN?**
Open browser DevTools (F12) → Console → type:
```js
const s = JSON.parse(localStorage.getItem('homevault')); s.pin = '1234'; localStorage.setItem('homevault', JSON.stringify(s));
```
This resets the PIN back to 1234.

**Can we use this on our phones?**
Yes — the site is mobile-friendly. On iPhone/Android, open it in Safari/Chrome and tap **Add to Home Screen** for an app-like experience.

**Does it cost anything?**
No. GitHub Pages is free. Supabase free tier allows up to 500MB database — more than enough for years of transactions.
