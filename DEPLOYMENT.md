# Vercel Deployment Guide for Hospital Bank MERN

This guide provides step-by-step instructions to deploy your Hospital Bank application on Vercel.

## Deployment Options

You have two main options:
1. **Option A (Recommended)**: Deploy both frontend and backend on Vercel
2. **Option B**: Deploy frontend on Vercel and backend on a separate service (Railway, Render, Fly.io)

---

## Option A: Deploy Both on Vercel (Monorepo)

### Step 1: Prerequisites
- Vercel Account (sign up at vercel.com)
- GitHub account with your code pushed
- MongoDB Atlas account (for database)

### Step 2: Prepare Your Code
1. Ensure you have a `.gitignore` file in the root directory:
```
node_modules/
.env
.env.local
dist/
backend/node_modules/
frontend/node_modules/
```

2. Push your code to GitHub:
```bash
git add .
git commit -m "Prepare for Vercel deployment"
git push origin main
```

### Step 3: Deploy on Vercel

#### Deploy Frontend:
1. Go to [vercel.com](https://vercel.com)
2. Click "New Project"
3. Import your GitHub repository
4. Select project root: `/frontend`
5. Set Build Command: `npm run build`
6. Set Output Directory: `dist`
7. Add Environment Variables:
   - `VITE_API_BASE_URL` = Your backend URL (e.g., `https://your-backend.vercel.app`)
8. Click "Deploy"

#### Deploy Backend:
1. Go to Vercel dashboard
2. Click "New Project"
3. Import the same GitHub repository
4. Select project root: `/backend`
5. Set Build Command: `npm run build`
6. Set Start Command: `node src/server.js`
7. Add Environment Variables:
   ```
   MONGODB_URI=your_mongodb_connection_string
   JWT_SECRET=your_jwt_secret_key
   CORS_ORIGIN=https://your-frontend.vercel.app
   PORT=5000
   ```
8. Click "Deploy"

### Step 4: Get MongoDB Connection String
1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a cluster (if not already done)
3. Click "Connect"
4. Choose "Connect your application"
5. Copy the connection string
6. Replace `<password>` with your database password
7. Add it to Vercel environment variables as `MONGODB_URI`

### Step 5: Update Frontend API Configuration
After you have the backend URL, add it to your frontend environment variables in Vercel:
- Variable Name: `VITE_API_BASE_URL`
- Variable Value: `https://your-backend-deployment.vercel.app`

Then redeploy the frontend.

---

## Option B: Deploy Frontend on Vercel + Backend on Railway/Render

### For Backend (Railway.app):
1. Go to [railway.app](https://railway.app)
2. Create new project
3. Select "GitHub" and authorize
4. Select your repository
5. Add MongoDB connection string variable
6. Deploy
7. Get the backend URL from Railway

### For Frontend:
1. Follow the frontend deployment steps from Option A
2. Use Railway backend URL as `VITE_API_BASE_URL`

---

## Environment Variables Checklist

### Backend (.env):
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/hospital_db
JWT_SECRET=your_secure_secret_key_here
CORS_ORIGIN=https://your-frontend.vercel.app
PORT=5000
```

### Frontend (.env.local or Vercel Dashboard):
```
VITE_API_BASE_URL=https://your-backend-url.vercel.app
```

---

## Important Notes

1. **CORS Configuration**: The backend already supports dynamic CORS from environment variables. Update `CORS_ORIGIN` in backend environment variables.

2. **Database**: Ensure MongoDB Atlas allows connections from Vercel's IP addresses:
   - Go to MongoDB Atlas → Network Access
   - Add IP address: `0.0.0.0/0` (for all IPs)

3. **JWT Secret**: Use a strong random string for `JWT_SECRET`. Generate one:
   ```bash
   node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
   ```

4. **Build Time**: First deployment may take 5-10 minutes. Subsequent deployments are faster with caching.

5. **Monitoring**: Use Vercel's dashboard to monitor deployments and view logs.

---

## Troubleshooting

### Frontend Can't Connect to Backend
- Check `VITE_API_BASE_URL` is correct in Vercel environment variables
- Verify `CORS_ORIGIN` in backend includes your frontend URL
- Check browser console for CORS errors

### Database Connection Fails
- Verify `MONGODB_URI` is correct
- Check MongoDB Atlas network access allows `0.0.0.0/0`
- Ensure database user has proper permissions

### Build Fails
- Check Vercel logs for specific errors
- Ensure `package.json` scripts are correct
- Verify all dependencies are listed in `package.json`

### 502 Bad Gateway Errors
- Check if backend is running (Vercel dashboard)
- Review backend logs for errors
- Restart the deployment

---

## Useful Commands for Local Testing

```bash
# Install dependencies
cd backend && npm install
cd ../frontend && npm install

# Test locally
cd backend && npm run dev
# In another terminal:
cd frontend && npm run dev

# Build for production
cd backend && npm run build
cd ../frontend && npm run build
```

---

## Next Steps After Deployment

1. Test all API endpoints with the frontend
2. Add custom domain (optional)
3. Set up monitoring/alerts
4. Configure backups for MongoDB
5. Document any custom configuration

---

For more help, visit:
- [Vercel Documentation](https://vercel.com/docs)
- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com)
- [Express Deployment Guide](https://expressjs.com/en/advanced/best-practice-performance.html)
