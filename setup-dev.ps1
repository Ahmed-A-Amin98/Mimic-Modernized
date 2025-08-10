# Mimic Development Setup Script for Windows
# This script helps set up the development environment for the Mimic project

Write-Host "🚀 Setting up Mimic Development Environment..." -ForegroundColor Green

# Check if Node.js is installed
Write-Host "Checking Node.js installation..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Please install Node.js >= 16.0.0 from https://nodejs.org/" -ForegroundColor Red
    exit 1
}

# Check if Yarn is installed
Write-Host "Checking Yarn installation..." -ForegroundColor Yellow
try {
    $yarnVersion = yarn --version
    Write-Host "✅ Yarn found: $yarnVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Yarn not found. Installing Yarn..." -ForegroundColor Yellow
    npm install -g yarn
}

# Setup Web Component
Write-Host "Setting up Web component..." -ForegroundColor Yellow
Set-Location "web"
if (Test-Path "node_modules") {
    Write-Host "Web dependencies already installed, skipping..." -ForegroundColor Blue
} else {
    Write-Host "Installing Web dependencies..." -ForegroundColor Yellow
    yarn install
}
Set-Location ".."

# Setup Rift Component
Write-Host "Setting up Rift component..." -ForegroundColor Yellow
Set-Location "rift"
if (Test-Path "node_modules") {
    Write-Host "Rift dependencies already installed, skipping..." -ForegroundColor Blue
} else {
    Write-Host "Installing Rift dependencies..." -ForegroundColor Yellow
    yarn install
}
Set-Location ".."

# Check for .NET Framework
Write-Host "Checking .NET Framework..." -ForegroundColor Yellow
try {
    $dotnetVersion = dotnet --version
    Write-Host "✅ .NET found: $dotnetVersion" -ForegroundColor Green
} catch {
    Write-Host "⚠️  .NET not found. You'll need Visual Studio or .NET Framework 4.8 for the Conduit component" -ForegroundColor Yellow
}

# Create environment file for Rift
Write-Host "Setting up environment variables..." -ForegroundColor Yellow
$riftEnvFile = "rift\.env"
if (-not (Test-Path $riftEnvFile)) {
    $jwtSecret = "mimic-dev-secret-" + (Get-Random -Minimum 1000 -Maximum 9999)
    "RIFT_JWT_SECRET=$jwtSecret" | Out-File -FilePath $riftEnvFile -Encoding UTF8
    Write-Host "✅ Created .env file with JWT secret for Rift" -ForegroundColor Green
} else {
    Write-Host "✅ .env file already exists" -ForegroundColor Green
}

Write-Host "`n🎉 Development environment setup complete!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Start the Web component: cd web && yarn serve" -ForegroundColor White
Write-Host "2. Start the Rift component: cd rift && yarn dev" -ForegroundColor White
Write-Host "3. Open conduit/Conduit.sln in Visual Studio and build/run" -ForegroundColor White
Write-Host "`nFor more information, see the README.md file" -ForegroundColor Cyan
