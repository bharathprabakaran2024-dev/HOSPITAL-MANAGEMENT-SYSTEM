# Quick Start Guide - Vercel Deployment

## 5-Minute Quick Deploy (Option A: Both on Vercel)

### Prerequisites
1. **GitHub**: Push your code
```bash
git add .
git commit -m "Ready for Vercel deployment"
git push origin main
```

2. **MongoDB**: Get your connection string
   - Go to MongoDB Atlas
   - Click Connect → Copy connection string
   - Save it somewhere safe

3. **Generate JWT Secret** (run in terminal):
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

---

## Deploy Backend

1. Go to **[vercel.com](https://vercel.com)**
2. Click **"New Project"**
3. **Import Repository** → Select your GitHub repo
4. **Configure**:
   - Framework Preset: **Node.js**
   - Root Directory: **`backend`**
   - Build Command: **`npm run build`**
   - Start Command: **`node src/server.js`**

5. **Add Environment Variables**:
   | Key | Value |
   |-----|-------|
   | `MONGODB_URI` | `mongodb+srv://user:pass@cluster.mongodb.net/hospitaldb` |
   | `JWT_SECRET` | Your generated secret |
   | `CORS_ORIGIN` | `*` (change later) |
   | `NODE_ENV` | `production` |

6. Click **Deploy** and wait for completion
7. **Copy your backend URL** (something like `https://hospital-backend-xyz.vercel.app`)

---

## Deploy Frontend

1. Click **"New Project"** in Vercel
2. **Import Repository** → Select your GitHub repo
3. **Configure**:
   - Framework: **Vite**
   - Root Directory: **`frontend`**
   - Build Command: **`npm run build`**
   - Output Directory: **`dist`**

4. **Add Environment Variables**:
   | Key | Value |
   |-----|-------|
   | `VITE_API_BASE_URL` | `https://your-backend-url.vercel.app` |

5. Click **Deploy** and wait

---

## Finalize Setup

1. Go back to **Backend project** in Vercel
2. Go to **Settings** → **Environment Variables**
3. Update `CORS_ORIGIN`: Change from `*` to your frontend URL
   ```
   https://your-frontend-url.vercel.app
   ```
4. Click **"Redeploy"** button

---

## Test the Deployment

✅ Open frontend URL in browser  
✅ Try to login/register  
✅ Check if API calls work  
✅ Check browser console for errors  

---

## Common Issues & Fixes

| Issue | Solution |
|-------|----------|
| "Cannot connect to backend" | Check `VITE_API_BASE_URL` in frontend env vars |
| "CORS error" | Verify `CORS_ORIGIN` in backend includes frontend URL |
| "Database connection failed" | Check MongoDB URI in backend env vars |
| "502 Bad Gateway" | Check backend logs in Vercel dashboard |

---

## Environment Variables Summary

### Backend needs:
```
MONGODB_URI=your_connection_string
JWT_SECRET=your_secret_key
CORS_ORIGIN=https://frontend-url.vercel.app
NODE_ENV=production
```

### Frontend needs:
```
VITE_API_BASE_URL=https://backend-url.vercel.app
```

---

## Useful Commands

```bash
# Test locally before deploying
cd backend && npm install && npm run dev
# In another terminal:
cd frontend && npm install && npm run dev

# Check code is ready
git status
git log --oneline -5
```

---

## Still Need Help?

1. Read [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed guide
2. Check [DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md)
3. Visit [Vercel Docs](https://vercel.com/docs)
4. Check Vercel logs for exact error messages

---

## Next: Custom Domain (Optional)

After deployment works:
1. Buy a domain
2. Go to Vercel Project Settings
3. Add Custom Domain
4. Follow DNS configuration steps

---

**Your app is now live! 🚀**
