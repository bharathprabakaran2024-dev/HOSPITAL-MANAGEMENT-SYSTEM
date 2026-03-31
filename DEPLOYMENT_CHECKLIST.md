# Vercel Deployment Checklist

## Pre-Deployment Checklist

### Code Preparation
- [ ] All code is committed to GitHub
- [ ] `.gitignore` file created (excludes node_modules, .env)
- [ ] No hardcoded API URLs (uses environment variables)
- [ ] No hardcoded secrets or API keys
- [ ] All dependencies are in `package.json`

### Environment Configuration
- [ ] MongoDB Atlas cluster created
- [ ] Database user created with strong password
- [ ] Network access allows Vercel IPs (0.0.0.0/0)
- [ ] JWT secret generated
- [ ] `.env.example` files created with all required variables

### Backend Preparation
- [ ] `vercel.json` created in backend directory
- [ ] `package.json` has correct scripts
- [ ] Build command is configured
- [ ] Start command is configured
- [ ] CORS_ORIGIN environment variable is set
- [ ] MongoDB connection string is prepared

### Frontend Preparation
- [ ] `vite.config.js` configured correctly
- [ ] `package.json` has build script
- [ ] API client uses `VITE_API_BASE_URL` from environment
- [ ] No hardcoded API URLs

---

## Deployment Steps

### Step 1: GitHub Setup
- [ ] Push code to GitHub mainbranch
```bash
git push origin main
```

### Step 2: Vercel Account
- [ ] Create Vercel account at vercel.com
- [ ] Connect GitHub account to Vercel

### Step 3: MongoDB Setup
- [ ] Go to MongoDB Atlas
- [ ] Get connection string
- [ ] Note the password

### Step 4: Deploy Backend
- [ ] Go to vercel.com dashboard
- [ ] Create new project
- [ ] Select GitHub repository
- [ ] Set root directory: `backend`
- [ ] Set build command: `npm run build`
- [ ] Set start command: `node src/server.js`
- [ ] Add environment variables:
  - MONGODB_URI: `your_connection_string`
  - JWT_SECRET: `your_jwt_secret`
  - CORS_ORIGIN: `https://your-frontend.vercel.app` (temporary: `*`)
  - NODE_ENV: `production`
- [ ] Note backend deployment URL

### Step 5: Deploy Frontend
- [ ] Create new Vercel project for frontend
- [ ] Select GitHub repository
- [ ] Set root directory: `frontend`
- [ ] Set build command: `npm run build`
- [ ] Set output directory: `dist`
- [ ] Add environment variables:
  - VITE_API_BASE_URL: `https://your-backend.vercel.app`
- [ ] Deploy

### Step 6: Update CORS
- [ ] Go to backend Vercel project settings
- [ ] Update CORS_ORIGIN with correct frontend URL
- [ ] Trigger redeploy or restart

---

## Post-Deployment Testing

- [ ] Frontend loads without errors
- [ ] Can login/register
- [ ] API calls work correctly
- [ ] Database operations succeed
- [ ] Authentication tokens work
- [ ] CORS works properly
- [ ] All pages display correctly

---

## Troubleshooting

- [ ] Check Vercel deployment logs for errors
- [ ] Verify all environment variables are set
- [ ] Test database connection separately
- [ ] Check MongoDB network access settings
- [ ] Verify CORS_ORIGIN matches frontend URL
- [ ] Check browser console for client-side errors

---

## Important URLs After Deployment

- Backend API: `https://your-backend.vercel.app`
- Frontend: `https://your-frontend.vercel.app`
- MongoDB Atlas: `https://www.mongodb.com/cloud/atlas`
- Vercel Dashboard: `https://vercel.com/dashboard`

---

## Performance Optimization (Optional)

- [ ] Enable caching headers
- [ ] Minify and optimize assets
- [ ] Set up CDN
- [ ] Configure database indexes
- [ ] Enable monitoring and logging

---

## Next Steps

1. After successful deployment, test all features thoroughly
2. Set up custom domain if needed
3. Configure analytics and monitoring
4. Set up automated backups for MongoDB
5. Document your deployment configuration
