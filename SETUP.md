# The Bread Corner — Complete Setup Guide
## Using Supabase (No Credit Card Required)

---

## What You Need
- A Google account (for Supabase login)
- The 4 files: index.html, admin.html, setup.sql, this guide
- About 30 minutes

---

## STEP 1 — Create Supabase Account

1. Go to: https://supabase.com
2. Click **"Start your project"**
3. Sign up with GitHub or Google (both are free, no card needed)
4. Click **"New project"**
5. Fill in:
   - **Name:** bread-corner
   - **Database Password:** choose a strong password (save it!)
   - **Region:** Southeast Asia (Singapore) — closest to Nepal
6. Click **"Create new project"** — wait ~2 minutes

---

## STEP 2 — Get Your API Keys

1. In your Supabase project, click the **Settings** icon (gear) in the left sidebar
2. Click **"API"**
3. You will see two things — copy both:
   - **Project URL** — looks like: `https://abcxyz.supabase.co`
   - **anon public key** — a long string starting with `eyJ...`

---

## STEP 3 — Set Up the Database

1. In Supabase, click **"SQL Editor"** in the left sidebar
2. Click **"New query"**
3. Open `setup.sql` in Notepad
4. Replace `PASTE_OWNER_EMAIL_HERE` (appears 4 times) with the owner's real email
   - Example: `owner@gmail.com`
5. Copy everything from setup.sql → paste into the SQL Editor
6. Click **"Run"** (green button)
7. You should see: **"Success. No rows returned"**

---

## STEP 4 — Enable Google Login (Optional but Recommended)

1. In Supabase, go to **Authentication → Providers**
2. Find **Google** → click to expand
3. Toggle it **ON**
4. You need a Google OAuth Client ID and Secret:
   - Go to: https://console.cloud.google.com
   - Create a project → APIs & Services → Credentials → Create OAuth Client ID
   - Application type: Web application
   - Add Authorized redirect URI: `https://abcxyz.supabase.co/auth/v1/callback`
     (use your real Supabase URL)
   - Copy Client ID and Client Secret back into Supabase

**If Google login is too complex, skip it — email/password login works perfectly fine.**

---

## STEP 5 — Paste Keys Into Both HTML Files

Open **index.html** in Notepad or VS Code. Find these lines near the bottom:

```
const SUPABASE_URL      = 'PASTE_YOUR_SUPABASE_URL_HERE';
const SUPABASE_ANON_KEY = 'PASTE_YOUR_SUPABASE_ANON_KEY_HERE';
```

Replace with your real values from Step 2:

```
const SUPABASE_URL      = 'https://abcxyz.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIs...';
```

Do the **exact same thing** in **admin.html**.

Also in **admin.html**, find and fill in:

```
const ADMIN_EMAIL = 'PASTE_OWNER_EMAIL_HERE';
```

Replace with the owner's email. Example:

```
const ADMIN_EMAIL = 'owner@gmail.com';
```

---

## STEP 6 — Deploy to Netlify (Free Hosting)

1. Go to: https://netlify.com
2. Click **"Sign up"** → sign up with GitHub or Google (free)
3. Click **"Add new site"** → **"Deploy manually"**
4. Drag and drop the entire **bread-corner-supabase** folder onto the page
5. Wait ~20 seconds
6. You get a live URL like: `https://sparkly-bread-12345.netlify.app`

That's your website! Share `yoursite.netlify.app` with customers.

---

## STEP 7 — Update Site URL in admin.html

In **admin.html**, find:

```
const SITE_URL = 'PASTE_YOUR_NETLIFY_URL_HERE';
```

Replace with your real Netlify URL:

```
const SITE_URL = 'https://sparkly-bread-12345.netlify.app';
```

Then **re-upload** the folder to Netlify (drag and drop again).

---

## STEP 8 — Add Netlify URL to Supabase

1. In Supabase → **Authentication → URL Configuration**
2. Add to **Redirect URLs**: `https://sparkly-bread-12345.netlify.app`
3. Click **Save**

---

## STEP 9 — Create Owner Account

1. Go to `yoursite.netlify.app` in your browser
2. Click **"Register"** tab
3. Register with the **owner's email** (same as ADMIN_EMAIL in admin.html)
4. Check email and confirm the account

Now the owner can log in to `yoursite.netlify.app/admin.html`

---

## ✅ Done! Daily Use Guide

**Owner (use admin.html on phone or tablet):**
1. Open `yoursite.netlify.app/admin.html`
2. Go to the **QR Code** tab
3. After each customer pays → show them the QR code on your screen
4. That's it! The stamp is added automatically on their phone

**Customer (first time):**
1. Scan QR code → website opens
2. Register with name + email (takes 30 seconds)
3. Confirm email → stamp is added

**When customer reaches 10 stamps:**
1. Customer sees a reward screen on their phone
2. They show you their phone
3. You go to **Customers** tab in admin → find their name → click **"✓ Redeem"**
4. Give them their free item!
5. Their card resets to 0 stamps automatically

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| "Invalid API key" error | Double-check you pasted the correct keys in both HTML files |
| QR code doesn't add stamp | Make sure DAILY_SECRET is identical in both index.html and admin.html |
| Google login doesn't work | Use email/password login instead — works just as well |
| Customer already stamped today | Normal — each QR code works once per day per customer |
| Can't find customer in admin list | Ask them to register first, then scan again |

---

**Shop:** The Bread Corner · Chandragiri, Kathmandu · 970-5380567
