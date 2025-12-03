# AARKA Web - Quick Reference

A quick reference card for common commands and tasks.

## 🚀 Getting Started

```bash
# Clone repository
git clone https://github.com/rajajanarthanan/aarkaweb.git
cd aarkaweb

# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run application
flutter run -d chrome
```

## 🔧 Development Commands

### Running the App

```bash
# Run in Chrome
flutter run -d chrome

# Run with hot reload
flutter run -d chrome --hot

# Run in debug mode
flutter run -d chrome --debug

# Run in profile mode
flutter run -d chrome --profile
```

### Code Generation

```bash
# Generate once
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on changes)
flutter pub run build_runner watch --delete-conflicting-outputs

# Clean generated files
flutter pub run build_runner clean
```

### Clean & Reset

```bash
# Clean build files
flutter clean

# Repair pub cache
flutter pub cache repair

# Complete reset
flutter clean
rm -rf build/
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🏗️ Build Commands

### Build for Production

```bash
# Standard web build
flutter build web --release

# Build with CanvasKit renderer
flutter build web --release --web-renderer canvaskit

# Build with auto renderer (recommended)
flutter build web --release --web-renderer auto

# Build with optimization
flutter build web --release --split-debug-info=build/debug_info
```

### Test Build Locally

```bash
# Build for web
flutter build web --release

# Serve locally (Python 3)
cd build/web
python3 -m http.server 8000

# Or with Python 2
python -m SimpleHTTPServer 8000

# Open: http://localhost:8000
```

## 🚀 Firebase Commands

### Authentication

```bash
# Login to Firebase
firebase login

# List projects
firebase projects:list

# Switch project
firebase use aarka-projects
```

### Deployment

```bash
# Deploy to hosting
firebase deploy --only hosting

# Deploy with message
firebase deploy --only hosting -m "Updated contact form"

# Deploy to preview channel
firebase hosting:channel:deploy preview

# View deployment history
firebase hosting:releases:list
```

### Monitoring

```bash
# View Functions logs
firebase functions:log

# View Functions logs (live)
firebase functions:log --only contactFormHandler

# List deployed functions
firebase functions:list
```

## 🔍 Debugging Commands

### Flutter Doctor

```bash
# Check Flutter installation
flutter doctor

# Verbose output
flutter doctor -v

# Check for updates
flutter upgrade
```

### Dependencies

```bash
# Show dependency tree
flutter pub deps

# Check for outdated packages
flutter pub outdated

# Update dependencies
flutter pub upgrade

# Get specific package version
flutter pub add package_name:^1.0.0
```

### DevTools

```bash
# Run with DevTools
flutter run -d chrome --devtools

# Open DevTools in browser
dart devtools
```

## 📦 Package Management

### Add New Package

```bash
# Add package
flutter pub add package_name

# Add dev dependency
flutter pub add --dev package_name

# Remove package
flutter pub remove package_name
```

### Update Packages

```bash
# Update all packages
flutter pub upgrade

# Update specific package
flutter pub upgrade package_name

# Get packages
flutter pub get
```

## 🧪 Testing Commands

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage

# Watch mode
flutter test --watch
```

## 🐛 Common Fixes

### Fix: Build Errors

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Fix: Pub Get Fails

```bash
flutter pub cache repair
flutter pub get
```

### Fix: Generated Files Missing

```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Fix: CORS Errors (Development)

```bash
flutter run -d chrome --web-browser-flag "--disable-web-security"
```

## 📝 Git Commands

### Basic Workflow

```bash
# Check status
git status

# Add changes
git add .

# Commit changes
git commit -m "Description of changes"

# Push to remote
git push origin master

# Pull latest changes
git pull origin master
```

### Branching

```bash
# Create new branch
git checkout -b feature/new-feature

# Switch branch
git checkout master

# Merge branch
git merge feature/new-feature

# Delete branch
git branch -d feature/new-feature
```

### Tags

```bash
# Create tag
git tag -a v1.0.0 -m "Version 1.0.0"

# Push tag
git push origin v1.0.0

# List tags
git tag -l
```

## 🔧 Configuration

### Environment Setup

```bash
# Enable web support
flutter config --enable-web

# Check settings
flutter config
```

### Firebase Configuration

```bash
# Initialize Firebase (if needed)
firebase init

# Select project
firebase use aarka-projects

# Get current project
firebase use
```

## 📊 Performance Analysis

### Build Size Analysis

```bash
# Analyze bundle size
flutter build web --release --analyze-size

# Generate source maps
flutter build web --release --source-maps
```

### Performance Profile

```bash
# Run in profile mode
flutter run -d chrome --profile

# Build profile version
flutter build web --profile
```

## 🔐 Security

### Update All Dependencies

```bash
# Check for security updates
flutter pub outdated

# Update all
flutter pub upgrade

# Verify no vulnerabilities
flutter pub deps
```

## 📱 Device Management

### List Available Devices

```bash
# List all devices
flutter devices

# List emulators
flutter emulators
```

### Chrome-specific

```bash
# Run in specific Chrome
flutter run -d chrome

# Run in Edge
flutter run -d edge

# Run with specific port
flutter run -d web-server --web-port=8080
```

## 🎨 Code Formatting

```bash
# Format all Dart files
dart format .

# Format specific file
dart format lib/main.dart

# Check formatting
dart format --output=none --set-exit-if-changed .
```

## 📈 Analytics & Monitoring

### Firebase Console URLs

```bash
# Hosting Dashboard
https://console.firebase.google.com/project/aarka-projects/hosting

# Functions Logs
https://console.firebase.google.com/project/aarka-projects/functions

# Usage & Billing
https://console.firebase.google.com/project/aarka-projects/usage
```

## 🆘 Help Commands

```bash
# Flutter help
flutter --help

# Command-specific help
flutter build --help
flutter run --help

# Firebase help
firebase --help
firebase deploy --help
```

## 📚 Useful URLs

- **Project**: https://aarka-projects.web.app
- **Repository**: https://github.com/rajajanarthanan/aarkaweb
- **Firebase Console**: https://console.firebase.google.com/project/aarka-projects
- **Flutter Docs**: https://flutter.dev/docs
- **Firebase Docs**: https://firebase.google.com/docs

## 🔗 File Paths (Important)

```
Configuration:
- pubspec.yaml              # Dependencies
- firebase.json             # Firebase config
- lib/resources/app_constants.dart  # App constants

Main Code:
- lib/main.dart             # Entry point
- lib/core/commons/router.dart  # Routes
- lib/services/api_service.dart  # API client

Build Output:
- build/web/                # Production build
```

## ⚡ Power User Tips

```bash
# Alias for common commands (add to ~/.bashrc or ~/.zshrc)
alias frun='flutter run -d chrome'
alias fbuild='flutter build web --release'
alias fdeploy='firebase deploy --only hosting'
alias fclean='flutter clean && flutter pub get'
alias fgen='flutter pub run build_runner build --delete-conflicting-outputs'
```

---

**Quick Reference Version**: 1.0  
**Last Updated**: December 2025

**Tip**: Bookmark this page for quick access to common commands!
