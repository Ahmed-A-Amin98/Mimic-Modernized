# GitHub Upload Helper Script for Mimic
# This script helps you upload the modernized Mimic project to your GitHub account

Write-Host "🚀 GitHub Upload Helper for Mimic" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green

# Check if git is configured
Write-Host "`nChecking Git configuration..." -ForegroundColor Yellow
$gitEmail = git config --global user.email
$gitName = git config --global user.name

if (-not $gitEmail -or $gitEmail -eq "") {
    Write-Host "❌ Git email not configured" -ForegroundColor Red
    Write-Host "Please run: git config --global user.email 'your-email@example.com'" -ForegroundColor Yellow
    exit 1
}

if (-not $gitName -or $gitName -eq "") {
    Write-Host "❌ Git name not configured" -ForegroundColor Red
    Write-Host "Please run: git config --global user.name 'Your Name'" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Git configured as: $gitName <$gitEmail>" -ForegroundColor Green

# Check if we have changes to commit
Write-Host "`nChecking for uncommitted changes..." -ForegroundColor Yellow
$status = git status --porcelain
if ($status) {
    Write-Host "📝 Found uncommitted changes, committing..." -ForegroundColor Yellow
    
    # Add all changes
    git add .
    
    # Commit with a descriptive message
    $commitMessage = @"
feat: modernize Mimic project with updated dependencies and development tools

- Update all dependencies to latest secure versions
- Add ESLint configurations for better code quality
- Create automated setup scripts for Windows and Unix
- Add Docker support with docker-compose and Dockerfiles
- Enhance TypeScript configurations with stricter type checking
- Update .NET Framework to 4.8 for better security
- Add comprehensive documentation and contributing guidelines
- Include health check endpoints for monitoring
- Add proper .gitignore and nginx configuration
- Improve development experience with better scripts and tooling
"@
    
    git commit -m $commitMessage
    Write-Host "✅ Changes committed successfully" -ForegroundColor Green
} else {
    Write-Host "✅ No uncommitted changes found" -ForegroundColor Green
}

# Check current remote
Write-Host "`nCurrent remote configuration:" -ForegroundColor Yellow
git remote -v

Write-Host "`n📋 Next Steps:" -ForegroundColor Cyan
Write-Host "1. Go to GitHub.com and create a new repository" -ForegroundColor White
Write-Host "2. Copy the repository URL (e.g., https://github.com/YOUR_USERNAME/Mimic.git)" -ForegroundColor White
Write-Host "3. Run the following command to update the remote:" -ForegroundColor White
Write-Host "   git remote set-url origin YOUR_REPOSITORY_URL" -ForegroundColor Yellow
Write-Host "4. Push to your repository:" -ForegroundColor White
Write-Host "   git push -u origin master" -ForegroundColor Yellow

Write-Host "`n💡 Tip: You can also use GitHub CLI if you have it installed:" -ForegroundColor Cyan
Write-Host "   gh repo create Mimic --public --source=. --remote=origin --push" -ForegroundColor Yellow

Write-Host "`n🎉 Your modernized Mimic project is ready for GitHub!" -ForegroundColor Green
