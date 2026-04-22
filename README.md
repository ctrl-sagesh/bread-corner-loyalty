# 🍞 The Bread Corner — Digital Loyalty Card System

A fully functional QR-based digital stamp loyalty card system built for **The Bread Corner** bakery in Chandragiri, Kathmandu, Nepal.

🔗 **Live Demo:** [thebreadcorner.netlify.app](https://thebreadcorner.netlify.app)

---

## 📱 What It Does

Customers scan a QR code at the counter after every purchase to collect digital stamps. At 10 stamps, they earn a free treat. No app download needed — works entirely in the browser.

### Customer Side
- Register and log in with **Email** or **Phone Number**
- Scan QR code → stamp added automatically
- Visual stamp card with progress bar
- Reward screen when 10 stamps are collected
- One stamp per day per customer (cheat-proof)

### Owner Side (Admin Dashboard)
- Permanent QR code to display at the counter (print once, use forever)
- View all customers and their stamp counts
- Redeem rewards with one click (resets stamps to 0)
- Stats: total customers, stamps today, rewards given
- Top customers leaderboard
- Two admin accounts supported (owner + developer)

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Frontend | HTML, CSS, JavaScript (vanilla — no frameworks) |
| Backend / Database | Supabase (PostgreSQL + Auth + Row Level Security) |
| Hosting | Netlify (free, drag-and-drop deploy) |
| QR Code | qrcode.js (CDN) |
| Fonts | Google Fonts — Poppins + Playfair Display |

---

## ✨ Features

- 📱 **Phone Number Login** — no email required, login with phone + password
- 📧 **Email Login** — traditional email + password with forgot password support
- 🔒 **Cheat-proof stamps** — one stamp per day enforced by database (stamp_logs table)
- 🎨 **Beautiful UI** — floating bakery animations, confetti on rewards, smooth transitions
- 🖨️ **Permanent QR code** — never changes, print once and paste at counter
- 🔐 **Row Level Security** — customers can only see their own data
- 📊 **Admin stats** — real-time customer data and daily stamp counts
- 📲 **Mobile first** — designed for phones (customers scan on their phone)

---

## 🗂️ Project Structure

```
bread-corner-supabase/
├── index.html       # Customer loyalty card page
├── admin.html       # Owner dashboard
├── setup.sql        # Supabase database schema + RLS policies
└── README.md        # This file
```

---

## 🚀 How to Deploy Your Own

1. Create a free account at [supabase.com](https://supabase.com)
2. Run `setup.sql` in the Supabase SQL Editor
3. Copy your Supabase URL and anon key into both HTML files
4. Disable "Confirm email" in Supabase → Authentication → Providers → Email
5. Deploy to [netlify.com](https://netlify.com) by drag and drop
6. Update `SITE_URL` and `ADMIN_EMAILS` in `admin.html`
7. Done!

---

## 📸 Screenshots

### Customer — Loyalty Card
> Stamp card with progress, floating bakery animations, reward screen

### Owner — Admin Dashboard  
> QR code tab, customer list with redeem button, stats overview

---

## 💡 How the Stamp System Works

```
Customer scans QR → URL opens with ?s=1 parameter
→ System checks stamp_logs table for today's date
→ If no stamp today → adds stamp + logs it
→ If already stamped today → shows "already stamped" message
→ At 10 stamps → reward screen with confetti 🎉
```

The QR code always points to `yoursite.netlify.app?s=1`. Opening the site directly (without `?s=1`) never adds a stamp — only scanning the QR does.

---

## 🏪 About

Built for **The Bread Corner** — a local bakery in Chandragiri, Kathmandu, Nepal.

- 📍 Chandragiri, Kathmandu
- 📞 970-5380567

---

## 👨‍💻 Developer

Built by **Sagesh Adhikari**  
Softwarica College of IT & E-Commerce, Kathmandu

---

*This was my first complete real-world project — a fully functional loyalty system deployed and actively used by a real business.*
