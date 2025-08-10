![Mimic Logo](assets/mimic-logo.png?raw=true)

[![Build Status](https://travis-ci.org/molenzwiebel/Mimic.svg?branch=master)](https://travis-ci.org/molenzwiebel/Mimic)
[![Discord](https://discordapp.com/api/guilds/249481856687407104/widget.png?style=shield)](https://discord.gg/bfxdsRC)

# :satellite: Mimic
The new League client. Except it's on your phone.

Mimic is a different UI for the new League client that renders on your phone as a webpage instead of an application on your computer. It allows you to go through the game setup flow (from lobby until the end of champ select) from the safety of your toilet seat.

This repository contains the source code for Mimic. [Looking for the page with features and downloads instead?](https://mimic.lol)

## 🚀 Quick Start

### Prerequisites
- **Node.js** >= 16.0.0 (for web and rift components)
- **Yarn** package manager
- **Visual Studio 2019/2022** or **Visual Studio Code** with C# extensions (for conduit component)
- **.NET Framework 4.8** (for conduit component)

### Development Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/molenzwiebel/Mimic.git
   cd Mimic
   ```

2. **Setup Web Component**
   ```bash
   cd web
   yarn install
   yarn serve  # Starts development server at http://localhost:8080
   ```

3. **Setup Rift Component**
   ```bash
   cd ../rift
   yarn install
   # Set environment variable for JWT secret
   export RIFT_JWT_SECRET=your-secret-key-here  # On Windows: set RIFT_JWT_SECRET=your-secret-key-here
   yarn dev  # Starts the tunneling server
   ```

4. **Setup Conduit Component**
   - Open `conduit/Conduit.sln` in Visual Studio
   - Restore NuGet packages
   - Build the solution
   - Run the application

## 📁 Project Structure

Mimic is composed of three different components: **web**, **conduit** and **rift**. Please read the appropriate READMEs in the subdirectories for information on how to develop for the platform.

- [**Web**](/web) is the user interface presented to users. It uses Vue with Typescript and handles the actual controlling of the client.

- [**Conduit**](/conduit) is the Windows application that redirects client traffic to the mobile website. It is written in C# and uses Websockets to connect to both the LCU and the mobile client.

- [**Rift**](/rift) is a Node/Express application that is responsible for tunneling a `Web <-> Conduit` connection through a central server. It also keeps track of the 6-digit codes issued to clients, doing so by signing JWT tokens. It does not get into contact with any raw data, since all traffic is end-to-end encrypted.

## 🔧 Development Commands

### Web Component
```bash
cd web
yarn install          # Install dependencies
yarn serve           # Start development server
yarn build           # Build for production
yarn lint            # Run ESLint
```

### Rift Component
```bash
cd rift
yarn install         # Install dependencies
yarn dev            # Start development server
yarn build          # Build TypeScript
yarn watch          # Watch for changes
yarn lint           # Run ESLint
```

### Conduit Component
- Open `conduit/Conduit.sln` in Visual Studio
- Build solution (Ctrl+Shift+B)
- Run application (F5)

## 🔒 Security Features

- **End-to-end encryption** between mobile client and Conduit
- **JWT token authentication** for secure device identification
- **No sensitive data exposure** through the Rift server
- **Secure WebSocket connections** with proper validation

## 🐛 Troubleshooting

### Common Issues

1. **Port conflicts**: Ensure ports 8080 (web) and 51001 (rift) are available
2. **JWT Secret**: Make sure `RIFT_JWT_SECRET` environment variable is set
3. **League Client**: Ensure League of Legends client is running for Conduit to connect
4. **Dependencies**: Run `yarn install` in both web and rift directories if you encounter module errors

### Getting Help

- Check the [Discord server](https://discord.gg/bfxdsRC) for community support
- Review the individual component READMEs for specific issues
- Ensure all prerequisites are properly installed

## 📝 Recent Updates

- Updated to .NET Framework 4.8 for better security and performance
- Upgraded Node.js dependencies to latest stable versions
- Added ESLint configuration for better code quality
- Improved TypeScript configurations with stricter type checking
- Enhanced development scripts and build processes

## License

Mimic and all of its components are released under the [MIT](https://github.com/molenzwiebel/Mimic/blob/master/LICENSE) license. See the index README for more info.
