# Khorcha Split — Supabase Setup Guide

Follow these steps **once** (done by Khourshed). Takes about 10 minutes.

---

## Step 1 — Create a free Supabase project

1. Go to **https://supabase.com** → Sign up / Log in
2. Click **New Project**
3. Name it `khorcha-split`
4. Choose region: **Europe West** (closest to UAE)
5. Set a strong database password → **Save it somewhere**
6. Click **Create new project** and wait ~1 minute

---

## Step 2 — Run the database schema

1. In your Supabase project, click **SQL Editor** in the left sidebar
2. Click **New query**
3. Open the file `schema.sql` from the repo, copy **all** its contents
4. Paste into the SQL Editor
5. Click **Run** — you should see green success messages

---

## Step 3 — Create login accounts for each person

1. Go to **Authentication → Users** in the left sidebar
2. Click **Add user → Create new user** for each person:

| Name      | Email (example)            | Password       |
|-----------|----------------------------|----------------|
| Khourshed | khourshed@yourmail.com     | ChooseAPassword |
| Mizan     | mizan@yourmail.com         | ChooseAPassword |
| Iqbal     | iqbal@yourmail.com         | ChooseAPassword |
| Raghib    | raghib@yourmail.com        | ChooseAPassword |

> Use their real email addresses. Share each person's password with them privately (WhatsApp etc).

---

## Step 4 — Get your API credentials

1. Go to **Project Settings → API** (gear icon in left sidebar)
2. Copy two things:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **anon public key** — long text starting with `eyJ...`

---

## Step 5 — Connect the app

1. Open the Khorcha Split app in your browser (after deploying to Vercel)
2. You will see a **"Connect your database"** screen
3. Paste in the **Project URL** and **anon public key**
4. Tap **Connect & Continue**

---

## Step 6 — First login & profile linking

1. Log in with **your** email and password (Khourshed)
2. First time only: you'll see a **"Who are you?"** screen
3. Tap **Khourshed** — this links your email to your profile
4. You're in! 🎉

---

## Step 7 — Set up email for each member

After logging in, go to **More (Settings) → Members**. For each person, tap the ✏️ edit button and enter their email address. This allows the app to recognize them when they log in.

Alternatively, each person can log in themselves and pick their name on the "Who are you?" screen — the app links the email automatically.

---

## Everyone else logs in

Share these details with Mizan, Iqbal and Raghib:
- The Vercel app URL (e.g. `https://khorcha-split.vercel.app`)
- The Supabase Project URL
- The anon public key
- Their personal email + password

They open the app, enter the Supabase credentials on the setup screen, then log in. Done — everyone sees the same data in real time.

---

## Troubleshooting

**"Incorrect email or password"** — Double-check the email/password in Supabase Authentication → Users.

**"Could not connect"** — Make sure the Project URL starts with `https://` and the anon key is the **public** key (not the secret key).

**"Account not recognised"** — The person's email is not set in their member profile. Go to Settings → Members and add it.
