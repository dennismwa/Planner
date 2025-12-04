# PlannerFlow Hosting Guide

## ⚠️ Important: This app requires Node.js hosting

PlannerFlow is a **Node.js application** and requires:
- Node.js 18+ runtime
- PostgreSQL database (not MySQL)

**Standard cPanel shared hosting will NOT work** unless it has Node.js support.

---

## Recommended Free Hosting Options

### 1. Railway.app (Recommended)
- ✅ Free tier available
- ✅ Includes PostgreSQL database
- ✅ Automatic deployments from GitHub
- ✅ No credit card required

**Steps:**
1. Create account at https://railway.app
2. Push PlannerFlow to GitHub
3. Create new project → Deploy from GitHub
4. Add PostgreSQL database (click "+ New" → "Database" → "PostgreSQL")
5. Railway auto-detects and runs the app

### 2. Render.com
- ✅ Free tier available
- ✅ PostgreSQL included
- ✅ Easy GitHub integration

**Steps:**
1. Create account at https://render.com
2. Create "Web Service" for backend (select Node environment)
3. Create "Static Site" for frontend
4. Add PostgreSQL database

### 3. Vercel + Supabase
- ✅ Vercel for frontend (free)
- ✅ Supabase for PostgreSQL database (free tier)
- ✅ Backend needs separate hosting

---

## If Your cPanel Has Node.js Support

Some hosts like A2 Hosting, SiteGround (GoGeek+), or Cloudways have Node.js.

**Check your cPanel for "Setup Node.js App" icon.**

If available:
1. Create Node.js application in cPanel
2. Set Node.js version to 18+
3. Set application root to `/backend`
4. Set startup file to `dist/main.js`
5. Run `npm install` and `npm run build`
6. Create PostgreSQL database (if available) or use external PostgreSQL

---

## Converting to MySQL (Advanced)

If you MUST use MySQL, the Prisma schema needs to be modified:

1. Change `provider = "postgresql"` to `provider = "mysql"` in `prisma/schema.prisma`
2. Update DATABASE_URL format to MySQL format
3. Run `npx prisma migrate dev` to recreate migrations
4. Some PostgreSQL-specific features may need adjustment

**This requires code changes and is not recommended for beginners.**

---

## Environment Variables Needed

Wherever you host, set these environment variables:

```
NODE_ENV=production
PORT=8000
DATABASE_URL=postgresql://user:password@host:5432/database
JWT_SECRET=your-secret-key-here
JWT_REFRESH_SECRET=your-refresh-secret-here
CORS_ORIGINS=https://your-domain.com
```

---

## Quick Decision Guide

| Your Situation | Recommendation |
|----------------|----------------|
| Want free & easy | Use Railway.app |
| Have cPanel with Node.js | Can work with setup |
| Only have basic cPanel + MySQL | Need different hosting |
| Want to learn | Try Railway or Render |

---

## Need Help?

The easiest path is Railway.app - it's free, includes a database, and takes about 10 minutes to set up.

