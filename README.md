# Akal College Council — Shop Billing System
## Hostinger Business Shared Hosting — Setup Guide

---

## What's inside this package

```
akal-billing-hostinger/
├── app.js          Node.js server (fully bundled — all code in one file)
├── package.json    Lists the one dependency you need to install (mysql2)
├── .env.example    Copy this to .env and fill in your credentials
├── db-init.sql     MySQL database schema + default admin user
├── public/         Built React frontend (served by the app at /akal/)
└── README.md       This file
```

---

## Step 1 — Create a MySQL database in hPanel

1. Log in to **hPanel** (hpanel.hostinger.com)
2. Go to **Hosting → Manage → Databases → MySQL Databases**
3. Create a new database, e.g. `akal`
4. Create a new database user and password
5. Add the user to the database with **All Privileges**
6. Note down: **Database name**, **Username**, **Password**
   (Full name shown in hPanel is usually `cpanelusername_akal` and `cpanelusername_user`)

---

## Step 2 — Import the database schema

1. Still in **Databases**, click **Enter phpMyAdmin** next to your new database
2. Click the **Import** tab at the top
3. Click **Choose File**, select `db-init.sql` from this package
4. Scroll down and click **Go**

This creates all 4 tables and seeds the default admin user:
- **Username:** `admin`  **Password:** `akal123`

> **Change the password immediately after first login.**

---

## Step 3 — Upload the app files

1. In hPanel, go to **File Manager** (or use FTP/SFTP)
2. Navigate to your domain's folder (e.g. `public_html` or a subdomain folder)
3. Create a new folder, e.g. `akal-billing/` — place it **outside** `public_html` to keep it private:
   - Recommended path: `/home/user/akal-billing/`
4. Upload **all files from this package** into that folder:
   - `app.js`, `package.json`, `.env.example`, `db-init.sql`, `README.md`
   - The entire `public/` folder

---

## Step 4 — Configure environment variables

1. In File Manager, rename `.env.example` to `.env`
2. Open `.env` and fill in your MySQL credentials:

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=cpanelusername_yourdbuser
DB_PASS=your_database_password
DB_NAME=cpanelusername_akal

SESSION_SECRET=paste_any_random_40_char_string_here

NODE_ENV=production
```

**Tip:** Generate a good session secret at: https://www.allkeysgenerator.com/Random/Security-Encryption-Key-Generator.aspx
(pick 256-bit, use the hex output)

---

## Step 5 — Set up the Node.js app in hPanel

1. In hPanel, go to **Hosting → Manage → Node.js**
2. Click **Create Application**
3. Fill in:
   - **Node.js version:** 20 (or 18 LTS)
   - **Application mode:** Production
   - **Application root:** `/home/user/akal-billing` ← the folder you uploaded to
   - **Application URL:** your domain or a subdomain (e.g. `billing.yourdomain.com`)
   - **Application startup file:** `app.js`
4. Click **Create**

---

## Step 6 — Install dependencies

1. Still on the Node.js app page in hPanel, click **Run NPM Install**
   (or open the terminal and run `npm install --production` in your app folder)
2. This installs the `mysql2` driver (the only dependency not bundled in `app.js`)

---

## Step 7 — Set environment variables in hPanel

1. On the Node.js app page, find the **Environment Variables** section
2. Add each variable from your `.env` file:

| Key | Value |
|-----|-------|
| `DB_HOST` | `localhost` |
| `DB_PORT` | `3306` |
| `DB_USER` | `cpanelusername_yourdbuser` |
| `DB_PASS` | `your_database_password` |
| `DB_NAME` | `cpanelusername_akal` |
| `SESSION_SECRET` | `your_random_string` |
| `NODE_ENV` | `production` |

> You can also use the `.env` file approach if hPanel supports loading it automatically — both work.

---

## Step 8 — Start the app and verify

1. Click **Start Application** (or **Restart** if already running)
2. Open your browser and visit:
   - `https://yourdomain.com/akal/` (or your subdomain root)
3. You should see the login page
4. Log in with: **admin / akal123**

---

## Troubleshooting

| Problem | Solution |
|---|---|
| "Application failed to start" | Check hPanel Node.js logs; verify `.env` DB credentials are correct |
| "Cannot connect to database" | Ensure DB_HOST=localhost, DB_PORT=3306 (shared hosting uses local socket) |
| "Table doesn't exist" | Re-import `db-init.sql` via phpMyAdmin |
| "404 Not Found" on /akal/ | Check Application URL in hPanel Node.js settings |
| Login fails | Verify admin user exists: phpMyAdmin → akal_users table |
| Session not persisting | SESSION_SECRET must be set; `akal_sessions` table created automatically on first run |

---

## After first login

1. **Change the admin password**: Settings → Change Password
2. **Add your shops**: Shop Master → Add Shop
3. **Generate bills**: Bills → Generate Bill

---

## Subdomain setup (optional, recommended)

If you want the app at `billing.college.com` instead of `college.com/akal/`:

1. In hPanel → **Subdomains**, create `billing.yourdomain.com`
2. Point it to a folder (e.g. `/home/user/billing-subdomain`)
3. In Node.js settings, set **Application URL** to `billing.yourdomain.com`
4. The app serves at `https://billing.yourdomain.com/akal/`

---

## File structure after upload

```
/home/user/akal-billing/       ← your app root
  app.js                       ← bundled server
  package.json
  .env                         ← your credentials (keep private!)
  node_modules/mysql2/         ← installed by npm install
  public/
    index.html
    assets/
```
