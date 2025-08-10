# Contributing to Mimic

Thank you for your interest in contributing to Mimic! This document provides guidelines and information for contributors.

## 🚀 Getting Started

### Prerequisites

- **Node.js** >= 16.0.0
- **Yarn** package manager
- **Visual Studio 2019/2022** or **Visual Studio Code** with C# extensions
- **.NET Framework 4.8**

### Quick Setup

1. **Fork and clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Mimic.git
   cd Mimic
   ```

2. **Run the setup script**
   - **Windows**: `.\setup-dev.ps1`
   - **Linux/macOS**: `./setup-dev.sh`

3. **Start development servers**
   ```bash
   # Terminal 1 - Web component
   cd web && yarn serve
   
   # Terminal 2 - Rift component
   cd rift && yarn dev
   
   # Terminal 3 - Conduit component (Windows only)
   # Open conduit/Conduit.sln in Visual Studio and run
   ```

## 📁 Project Structure

```
Mimic/
├── web/           # Vue.js frontend (mobile interface)
├── conduit/       # C# Windows application (League client connector)
├── rift/          # Node.js server (tunneling service)
├── assets/        # Project assets and logos
└── docs/          # Documentation
```

## 🔧 Development Guidelines

### Code Style

- **TypeScript**: Use strict mode, prefer `const` over `let`, avoid `any`
- **Vue**: Use Vue 2 with TypeScript decorators, follow Vue style guide
- **C#**: Follow Microsoft C# coding conventions
- **Node.js**: Use async/await, proper error handling

### Commit Messages

Follow the [Conventional Commits](https://www.conventionalcommits.org/) format:

```
type(scope): description

feat(web): add new champion picker component
fix(rift): resolve WebSocket connection timeout
docs(readme): update installation instructions
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

### Testing

- **Web**: Write unit tests for Vue components
- **Rift**: Test API endpoints and WebSocket connections
- **Conduit**: Test League client integration

## 🐛 Bug Reports

When reporting bugs, please include:

1. **Environment**: OS, Node.js version, browser (for web)
2. **Steps to reproduce**: Clear, step-by-step instructions
3. **Expected behavior**: What should happen
4. **Actual behavior**: What actually happens
5. **Screenshots/logs**: If applicable

## 💡 Feature Requests

When requesting features:

1. **Clear description**: What the feature should do
2. **Use case**: Why this feature is needed
3. **Implementation ideas**: How it might be implemented (optional)

## 🔒 Security

- **Never commit sensitive data** (API keys, passwords, etc.)
- **Use environment variables** for configuration
- **Report security issues** privately to maintainers
- **Follow security best practices** in code

## 📝 Pull Request Process

1. **Create a feature branch** from `master`
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following the coding guidelines

3. **Test your changes**
   - Run linting: `yarn lint`
   - Test functionality manually
   - Ensure all components work together

4. **Commit your changes** with conventional commit messages

5. **Push to your fork** and create a pull request

6. **Wait for review** and address any feedback

### PR Checklist

- [ ] Code follows style guidelines
- [ ] Tests pass (if applicable)
- [ ] Documentation updated
- [ ] No sensitive data exposed
- [ ] Changes work across all components

## 🏗️ Architecture Decisions

### Web Component (Vue.js)
- **Framework**: Vue 2 with TypeScript
- **Styling**: Stylus with component-scoped styles
- **State Management**: Vue's reactive system
- **Build Tool**: Vue CLI

### Conduit Component (C#)
- **Framework**: .NET Framework 4.8
- **UI**: WPF with XAML
- **Communication**: WebSocket client/server
- **Security**: RSA encryption for end-to-end communication

### Rift Component (Node.js)
- **Framework**: Express.js with TypeScript
- **Database**: SQLite for code storage
- **Authentication**: JWT tokens
- **Communication**: WebSocket server

## 🤝 Community

- **Discord**: Join our [Discord server](https://discord.gg/bfxdsRC)
- **Issues**: Use GitHub issues for bugs and feature requests
- **Discussions**: Use GitHub Discussions for questions and ideas

## 📄 License

By contributing to Mimic, you agree that your contributions will be licensed under the MIT License.

## 🙏 Acknowledgments

Thank you to all contributors who have helped make Mimic better!

---

For questions about contributing, feel free to ask in our Discord server or open a GitHub issue.
