# Hospital Bank - Vercel Deployment Checker (Windows)

Write-Host "🚀 Hospital Bank - Vercel Deployment Checker" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host ""

# Check if Node.js is installed
$nodeVersion = node --version 2>$null
if (-not $nodeVersion) {
    Write-Host "❌ Node.js is not installed" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Node.js version: $nodeVersion" -ForegroundColor Green

# Check if npm is installed
$npmVersion = npm --version 2>$null
if (-not $npmVersion) {
    Write-Host "❌ npm is not installed" -ForegroundColor Red
    exit 1
}
Write-Host "✅ npm version: $npmVersion" -ForegroundColor Green

# Check if git is installed
$gitVersion = git --version 2>$null
if (-not $gitVersion) {
    Write-Host "❌ git is not installed" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Git installed" -ForegroundColor Green
Write-Host ""

# Check directory structure
Write-Host "📂 Checking directory structure..." -ForegroundColor Cyan
if (-not (Test-Path "backend")) {
    Write-Host "❌ Missing backend directory" -ForegroundColor Red
    exit 1
}
Write-Host "✅ backend directory exists" -ForegroundColor Green

if (-not (Test-Path "frontend")) {
    Write-Host "❌ Missing frontend directory" -ForegroundColor Red
    exit 1
}
Write-Host "✅ frontend directory exists" -ForegroundColor Green
Write-Host ""

# Check package.json files
Write-Host "📦 Checking package.json files..." -ForegroundColor Cyan
if (-not (Test-Path "backend/package.json")) {
    Write-Host "❌ backend/package.json not found" -ForegroundColor Red
    exit 1
}
Write-Host "✅ backend/package.json exists" -ForegroundColor Green

if (-not (Test-Path "frontend/package.json")) {
    Write-Host "❌ frontend/package.json not found" -ForegroundColor Red
    exit 1
}
Write-Host "✅ frontend/package.json exists" -ForegroundColor Green
Write-Host ""

# Check .env files exist
Write-Host "🔐 Checking environment files..." -ForegroundColor Cyan
if (-not (Test-Path "backend/.env")) {
    Write-Host "⚠️  Warning: backend/.env not found" -ForegroundColor Yellow
    Write-Host "   Create one from backend/.env.example"
}

if (-not (Test-Path "frontend/.env.local")) {
    Write-Host "⚠️  Warning: frontend/.env.local not found" -ForegroundColor Yellow
    Write-Host "   Create one from frontend/.env.example"
}
Write-Host ""

# Check if vercel.json files exist
Write-Host "⚙️  Checking Vercel configuration..." -ForegroundColor Cyan
if (-not (Test-Path "vercel.json")) {
    Write-Host "❌ Root vercel.json not found" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Root vercel.json exists" -ForegroundColor Green

if (-not (Test-Path "backend/vercel.json")) {
    Write-Host "❌ backend/vercel.json not found" -ForegroundColor Red
    exit 1
}
Write-Host "✅ backend/vercel.json exists" -ForegroundColor Green
Write-Host ""

# Check if git repository exists
Write-Host "🔗 Checking git status..." -ForegroundColor Cyan
if (-not (Test-Path ".git")) {
    Write-Host "⚠️  Warning: Not a git repository" -ForegroundColor Yellow
    Write-Host "   Run: git init && git remote add origin <your-repo>"
} else {
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
}
Write-Host ""

# Check Node modules installation
Write-Host "📥 Checking dependencies..." -ForegroundColor Cyan
$installDeps = Read-Host "Install dependencies? (y/n)"
if ($installDeps -eq 'y' -or $installDeps -eq 'Y') {
    Write-Host "Installing backend dependencies..." -ForegroundColor Cyan
    Set-Location backend
    npm install --quiet
    Set-Location ..
    
    Write-Host "Installing frontend dependencies..." -ForegroundColor Cyan
    Set-Location frontend
    npm install --quiet
    Set-Location ..
    
    Write-Host "✅ Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "⏭️  Skipping dependency installation" -ForegroundColor Yellow
}
Write-Host ""

# Summary
Write-Host "✅ Pre-deployment checks completed!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Next steps:" -ForegroundColor Cyan
Write-Host "1. Create/update backend/.env with MongoDB URI and JWT_SECRET"
Write-Host "2. Create/update frontend/.env.local with VITE_API_BASE_URL"
Write-Host "3. Commit and push to GitHub: git push origin main"
Write-Host "4. Go to vercel.com and deploy your projects"
Write-Host ""
Write-Host "📖 For detailed guide, see: DEPLOYMENT.md" -ForegroundColor Magenta
Write-Host "📝 For quick guide, see: QUICK_START_DEPLOY.md" -ForegroundColor Magenta
Write-Host ""
