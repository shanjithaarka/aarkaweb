# AARKA Web - Setup Guide

This guide provides detailed instructions for setting up the AARKA web application development environment.

## 📋 Table of Contents

1. [System Requirements](#system-requirements)
2. [Development Environment Setup](#development-environment-setup)
3. [Project Setup](#project-setup)
4. [Firebase Configuration](#firebase-configuration)
5. [Running the Application](#running-the-application)
6. [Troubleshooting](#troubleshooting)

## System Requirements

### Minimum Requirements

- **Operating System**: Windows 10/11, macOS 10.14+, or Linux (Ubuntu 18.04+)
- **RAM**: 8GB (16GB recommended)
- **Disk Space**: 5GB free space
- **Internet Connection**: Required for initial setup and deployment

### Required Software

1. **Flutter SDK** (3.7.2 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   
2. **Dart SDK** (3.7.2 or higher)
   - Included with Flutter SDK
   
3. **Git**
   - Download from: https://git-scm.com/downloads
   
4. **Code Editor** (Choose one)
   - Visual Studio Code (Recommended)
   - Android Studio
   - IntelliJ IDEA

5. **Web Browser**
   - Google Chrome (Recommended for development)
   - Firefox, Edge, or Safari

## Development Environment Setup

### Step 1: Install Flutter

#### On macOS/Linux:

```bash
# Download Flutter SDK
git clone https://github.com/flutter/flutter.git -b stable
cd flutter

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor
```

#### On Windows:

1. Download Flutter SDK from https://flutter.dev
2. Extract to `C:\src\flutter`
3. Add `C:\src\flutter\bin` to PATH environment variable
4. Run `flutter doctor` in command prompt

### Step 2: Enable Web Support

```bash
# Enable web platform
flutter config --enable-web

# Verify web is enabled
flutter devices
# Should show Chrome and other web browsers
```

### Step 3: Install VS Code Extensions (Optional but Recommended)

If using Visual Studio Code, install:
- Flutter extension
- Dart extension
- Firebase extension
- Better Comments extension

## Project Setup

### Step 1: Clone the Repository

```bash
# Clone the project
git clone https://github.com/rajajanarthanan/aarkaweb.git
cd aarkaweb
```

### Step 2: Install Dependencies

```bash
# Get all Flutter packages
flutter pub get

# Verify no issues
flutter doctor
```

### Step 3: Generate Code

The project uses code generation for BLoC, Freezed, and Injectable:

```bash
# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs

# For continuous code generation during development
flutter pub run build_runner watch --delete-conflicting-outputs
```

## Firebase Configuration

### Step 1: Firebase Project Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. The project is already configured with `aarka-projects`
3. If setting up a new Firebase project:
   - Create a new Firebase project
   - Enable Cloud Functions
   - Enable Hosting

### Step 2: Firebase CLI Installation

```bash
# Install Firebase CLI globally
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase (if needed)
firebase init
# Select: Hosting, Functions
```

### Step 3: Configure Firebase in Project

The project already has Firebase configured. The configuration files are:

- `firebase.json` - Firebase hosting configuration
- `lib/firebase_options.dart` - Firebase options (if using Firebase SDK)

### Step 4: Environment Variables

The API base URL is configured in `lib/resources/app_constants.dart`:

```dart
static const String baseUrl = 
    "https://us-central1-aarka-projects.cloudfunctions.net/";
```

Update this if using a different Firebase project.

## Running the Application

### Development Mode

```bash
# Run on Chrome (default)
flutter run -d chrome

# Run with hot reload enabled
flutter run -d chrome --hot

# Run on a specific browser
flutter run -d edge
flutter run -d firefox
```

### Debug Mode with DevTools

```bash
# Run with DevTools
flutter run -d chrome --devtools

# Or open DevTools after running
flutter run -d chrome
# Then open: http://localhost:9100 (or the URL shown in console)
```

### Build for Testing

```bash
# Build web version for testing
flutter build web --profile

# Serve locally
cd build/web
python -m http.server 8000
# Open: http://localhost:8000
```

## Project Structure After Setup

```
aarkaweb/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── core/                     # Core features (pages, blocs)
│   │   ├── home/                 # Home page
│   │   ├── about/                # About page
│   │   ├── contact/              # Contact page
│   │   └── commons/              # Shared components and router
│   ├── di/                       # Dependency injection
│   ├── resources/                # Constants, themes, assets
│   ├── services/                 # API services
│   └── utils/                    # Utility functions
├── assets/                       # Static assets
├── build/web/                    # Build output (after build)
├── firebase.json                 # Firebase configuration
└── pubspec.yaml                  # Dependencies
```

## Troubleshooting

### Common Issues

#### Issue: "Flutter command not found"
**Solution**: 
- Ensure Flutter is added to PATH
- Restart terminal/command prompt
- Run `flutter doctor` to verify

#### Issue: "Chrome not found"
**Solution**:
- Install Google Chrome
- Run `flutter config --enable-web`
- Run `flutter devices` to verify

#### Issue: "pub get failed"
**Solution**:
```bash
flutter clean
flutter pub cache repair
flutter pub get
```

#### Issue: "Build runner fails"
**Solution**:
```bash
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Issue: "Cannot find generated files"
**Solution**:
- Ensure build_runner has completed successfully
- Check for `.freezed.dart`, `.g.dart` files in respective directories
- Run code generation again

#### Issue: "CORS errors in browser"
**Solution**:
- This is expected in development
- Use `flutter run -d chrome --web-browser-flag "--disable-web-security"`
- For production, CORS is handled by Firebase Cloud Functions

### Getting Help

1. Check Flutter documentation: https://flutter.dev/docs
2. Review Firebase documentation: https://firebase.google.com/docs
3. Check project issues on GitHub
4. Contact the development team

## Next Steps

After successful setup:

1. Review the [Architecture Guide](./ARCHITECTURE.md)
2. Understand the [API Documentation](./API_DOCUMENTATION.md)
3. Learn about [Deployment](./DEPLOYMENT.md)
4. Read [Maintenance Guide](./MAINTENANCE.md)

---

**Setup Version**: 1.0  
**Last Updated**: December 2025
