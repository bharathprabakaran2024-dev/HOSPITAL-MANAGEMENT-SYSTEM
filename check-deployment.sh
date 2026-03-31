#!/bin/bash

echo "🚀 Hospital Bank - Vercel Deployment Checker"
echo "=============================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed"
    exit 1
fi
echo "✅ Node.js version: $(node --version)"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed"
    exit 1
fi
echo "✅ npm version: $(npm --version)"

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ git is not installed"
    exit 1
fi
echo "✅ Git installed"
echo ""

# Check directory structure
echo "📂 Checking directory structure..."
if [ ! -d "backend" ]; then
    echo "❌ Missing backend directory"
    exit 1
fi
echo "✅ backend directory exists"

if [ ! -d "frontend" ]; then
    echo "❌ Missing frontend directory"
    exit 1
fi
echo "✅ frontend directory exists"
echo ""

# Check package.json files
echo "📦 Checking package.json files..."
if [ ! -f "backend/package.json" ]; then
    echo "❌ backend/package.json not found"
    exit 1
fi
echo "✅ backend/package.json exists"

if [ ! -f "frontend/package.json" ]; then
    echo "❌ frontend/package.json not found"
    exit 1
fi
echo "✅ frontend/package.json exists"
echo ""

# Check .env files exist
echo "🔐 Checking environment files..."
if [ ! -f "backend/.env" ]; then
    echo "⚠️  Warning: backend/.env not found"
    echo "   Create one from backend/.env.example"
fi

if [ ! -f "frontend/.env.local" ]; then
    echo "⚠️  Warning: frontend/.env.local not found"
    echo "   Create one from frontend/.env.example"
fi
echo ""

# Check if vercel.json files exist
echo "⚙️  Checking Vercel configuration..."
if [ ! -f "vercel.json" ]; then
    echo "❌ Root vercel.json not found"
    exit 1
fi
echo "✅ Root vercel.json exists"

if [ ! -f "backend/vercel.json" ]; then
    echo "❌ backend/vercel.json not found"
    exit 1
fi
echo "✅ backend/vercel.json exists"
echo ""

# Check if git repository exists
echo "🔗 Checking git status..."
if [ ! -d ".git" ]; then
    echo "⚠️  Warning: Not a git repository"
    echo "   Run: git init && git remote add origin <your-repo>"
else
    echo "✅ Git repository initialized"
    
    # Check for uncommitted changes
    if ! git diff --quiet; then
        echo "⚠️  Warning: You have uncommitted changes"
        echo "   Run: git add . && git commit -m 'Deployment ready'"
    fi
fi
echo ""

# Check Node modules installation
echo "📥 Checking dependencies..."
read -p "Install dependencies? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Installing backend dependencies..."
    cd backend && npm install --quiet
    cd ..
    
    echo "Installing frontend dependencies..."
    cd frontend && npm install --quiet
    cd ..
    
    echo "✅ Dependencies installed"
else
    echo "⏭️  Skipping dependency installation"
fi
echo ""

# Summary
echo "✅ Pre-deployment checks completed!"
echo ""
echo "📋 Next steps:"
echo "1. Create/update backend/.env with MongoDB URI and JWT_SECRET"
echo "2. Create/update frontend/.env.local with VITE_API_BASE_URL"
echo "3. Commit and push to GitHub: git push origin main"
echo "4. Go to vercel.com and deploy your projects"
echo ""
echo "📖 For detailed guide, see: DEPLOYMENT.md"
echo "📝 For quick guide, see: QUICK_START_DEPLOY.md"
echo ""
