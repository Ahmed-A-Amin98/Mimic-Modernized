#!/bin/bash

# Mimic Development Setup Script for Unix-based systems
# This script helps set up the development environment for the Mimic project

echo "🚀 Setting up Mimic Development Environment..."

# Check if Node.js is installed
echo "Checking Node.js installation..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "✅ Node.js found: $NODE_VERSION"
else
    echo "❌ Node.js not found. Please install Node.js >= 16.0.0 from https://nodejs.org/"
    exit 1
fi

# Check if Yarn is installed
echo "Checking Yarn installation..."
if command -v yarn &> /dev/null; then
    YARN_VERSION=$(yarn --version)
    echo "✅ Yarn found: $YARN_VERSION"
else
    echo "❌ Yarn not found. Installing Yarn..."
    npm install -g yarn
fi

# Setup Web Component
echo "Setting up Web component..."
cd web
if [ -d "node_modules" ]; then
    echo "Web dependencies already installed, skipping..."
else
    echo "Installing Web dependencies..."
    yarn install
fi
cd ..

# Setup Rift Component
echo "Setting up Rift component..."
cd rift
if [ -d "node_modules" ]; then
    echo "Rift dependencies already installed, skipping..."
else
    echo "Installing Rift dependencies..."
    yarn install
fi
cd ..

# Check for .NET (optional)
echo "Checking .NET installation..."
if command -v dotnet &> /dev/null; then
    DOTNET_VERSION=$(dotnet --version)
    echo "✅ .NET found: $DOTNET_VERSION"
else
    echo "⚠️  .NET not found. You'll need .NET Framework 4.8 for the Conduit component"
fi

# Create environment file for Rift
echo "Setting up environment variables..."
RIFT_ENV_FILE="rift/.env"
if [ ! -f "$RIFT_ENV_FILE" ]; then
    JWT_SECRET="mimic-dev-secret-$(shuf -i 1000-9999 -n 1)"
    echo "RIFT_JWT_SECRET=$JWT_SECRET" > "$RIFT_ENV_FILE"
    echo "✅ Created .env file with JWT secret for Rift"
else
    echo "✅ .env file already exists"
fi

echo ""
echo "🎉 Development environment setup complete!"
echo ""
echo "Next steps:"
echo "1. Start the Web component: cd web && yarn serve"
echo "2. Start the Rift component: cd rift && yarn dev"
echo "3. Open conduit/Conduit.sln in Visual Studio and build/run"
echo ""
echo "For more information, see the README.md file"
