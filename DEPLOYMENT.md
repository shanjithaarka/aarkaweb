# AARKA Web - Deployment Guide

This guide covers the deployment process for the AARKA web application to Firebase Hosting.

## 📋 Table of Contents

1. [Deployment Overview](#deployment-overview)
2. [Prerequisites](#prerequisites)
3. [Build Process](#build-process)
4. [Firebase Hosting Configuration](#firebase-hosting-configuration)
5. [Deployment Steps](#deployment-steps)
6. [Post-Deployment](#post-deployment)
7. [Rollback Procedures](#rollback-procedures)
8. [CI/CD Integration](#cicd-integration)

## Deployment Overview

The AARKA web application is deployed to **Firebase Hosting**, which provides:

- ✅ Global CDN for fast content delivery
- ✅ Automatic SSL certificate
- ✅ Custom domain support
- ✅ Version history and rollback
- ✅ Preview channels for testing

### Current Deployment

- **Project ID**: `aarka-projects`
- **Hosting URL**: `https://aarka-projects.web.app` or `https://aarka-projects.firebaseapp.com`
- **Build Output**: `build/web/`

## Prerequisites

### Required Tools

1. **Flutter SDK** (3.7.2+)
   ```bash
   flutter --version
   ```

2. **Firebase CLI**
   ```bash
   npm install -g firebase-tools
   firebase --version
   ```

3. **Node.js** (for Firebase CLI)
   ```bash
   node --version
   ```

### Firebase Authentication

```bash
# Login to Firebase
firebase login

# Verify login
firebase projects:list

# Should show 'aarka-projects' in the list
```

## Build Process

### Step 1: Pre-Build Checklist

- [ ] All changes committed to git
- [ ] Tests passing
- [ ] Code generation completed
- [ ] Dependencies up to date

### Step 2: Clean Build

```bash
# Clean previous builds
flutter clean

# Get dependencies
flutter pub get

# Run code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 3: Build for Production

```bash
# Build web release version
flutter build web --release

# Build with specific optimization
flutter build web --release --web-renderer canvaskit

# Or use auto renderer (recommended)
flutter build web --release --web-renderer auto
```

### Build Output

After successful build, files are generated in `build/web/`:

```
build/web/
├── index.html              # Main HTML file
├── main.dart.js            # Compiled Dart code
├── flutter.js              # Flutter web engine
├── flutter_service_worker.js
├── manifest.json           # Web app manifest
├── robots.txt              # SEO robots file
├── sitemap.xml             # SEO sitemap
├── assets/                 # App assets
├── canvaskit/              # CanvasKit renderer
└── icons/                  # App icons
```

## Firebase Hosting Configuration

### firebase.json

The Firebase configuration is in `firebase.json`:

```json
{
  "hosting": {
    "public": "build/web",
    "ignore": [
      "firebase.json",
      "**/.*",
      "**/node_modules/**"
    ],
    "rewrites": [
      {
        "source": "**",
        "destination": "/index.html"
      }
    ]
  }
}
```

### Key Configuration Points

1. **public**: `"build/web"` - Points to Flutter build output
2. **rewrites**: Routes all URLs to index.html for SPA routing
3. **ignore**: Excludes unnecessary files from deployment

### Custom Domain (If Configured)

To add a custom domain:

```bash
# Add domain in Firebase Console
# Settings → Hosting → Add custom domain

# Or via CLI
firebase hosting:channel:deploy production --only hosting
```

## Deployment Steps

### Standard Deployment

```bash
# Deploy to production
firebase deploy --only hosting

# Output example:
# ✔  Deploy complete!
# Project Console: https://console.firebase.google.com/project/aarka-projects
# Hosting URL: https://aarka-projects.web.app
```

### Preview Deployment (Testing)

Test changes before production:

```bash
# Create a preview channel
firebase hosting:channel:deploy preview

# Or with custom channel name
firebase hosting:channel:deploy staging

# Deploy expires in 7 days by default
```

### Targeted Deployment

```bash
# Deploy only hosting (skip functions)
firebase deploy --only hosting

# Deploy with message
firebase deploy --only hosting -m "Version 1.0.1 - Bug fixes"
```

## Post-Deployment

### Step 1: Verify Deployment

1. **Check Hosting URL**
   - Visit `https://aarka-projects.web.app`
   - Verify all pages load correctly

2. **Test Navigation**
   - Home: `/`
   - About: `/about`
   - Packages: `/packages`
   - Contact: `/contact`

3. **Test Features**
   - [ ] Theme toggle works
   - [ ] Contact form submits
   - [ ] All images load
   - [ ] Responsive layout works
   - [ ] No console errors

### Step 2: Performance Check

```bash
# Use Firebase Hosting metrics
# Check in Firebase Console → Hosting → Usage

# Or use Lighthouse in Chrome DevTools
# - Open DevTools
# - Go to Lighthouse tab
# - Run audit
```

### Step 3: SEO Verification

- Verify `robots.txt` is accessible: `https://aarka-projects.web.app/robots.txt`
- Verify `sitemap.xml` is accessible: `https://aarka-projects.web.app/sitemap.xml`
- Check meta tags in source

## Rollback Procedures

### View Deployment History

```bash
# List recent deployments
firebase hosting:releases:list

# Shows version history with timestamps
```

### Rollback to Previous Version

```bash
# Via Firebase Console
# 1. Go to Firebase Console → Hosting
# 2. Click on "Release history"
# 3. Find the version to rollback to
# 4. Click "..." menu → "Rollback"

# Via CLI
firebase hosting:clone <SOURCE_SITE_ID>:<SOURCE_VERSION_ID> <TARGET_SITE_ID>
```

### Emergency Rollback

If the current deployment has critical issues:

1. Identify last working deployment in Firebase Console
2. Click "Rollback" on that version
3. Verify the rollback worked
4. Fix issues locally
5. Redeploy when ready

## CI/CD Integration

### GitHub Actions (Example)

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Firebase Hosting

on:
  push:
    branches:
      - main

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.7.2'
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Run code generation
        run: flutter pub run build_runner build --delete-conflicting-outputs
      
      - name: Build web
        run: flutter build web --release
      
      - name: Deploy to Firebase
        uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
          channelId: live
          projectId: aarka-projects
```

### Manual Deployment Checklist

Before deploying:

- [ ] Test locally with `flutter run -d chrome`
- [ ] Run production build: `flutter build web --release`
- [ ] Test built version locally (serve from build/web)
- [ ] Check no errors in console
- [ ] Verify all assets load
- [ ] Deploy to preview channel first
- [ ] Test preview URL
- [ ] Deploy to production
- [ ] Verify production URL
- [ ] Monitor for errors

## Deployment Best Practices

### 1. Version Control

```bash
# Tag releases
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

### 2. Deployment Schedule

- **Weekdays**: Safer for deployments (support available)
- **Off-peak hours**: Less user impact
- **Avoid Fridays**: Issues harder to fix over weekend

### 3. Monitoring

After deployment, monitor:
- Firebase Console → Hosting → Usage
- Browser console for errors
- Contact form submissions
- User feedback

### 4. Backup

- Firebase automatically maintains version history
- Keep local backups of working builds
- Document configuration changes

## Troubleshooting

### Issue: Build fails

```bash
# Solution
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
flutter build web --release
```

### Issue: Deployment stuck

```bash
# Cancel and retry
Ctrl+C
firebase deploy --only hosting
```

### Issue: 404 on routes

- Verify rewrites in `firebase.json`
- Ensure PathUrlStrategy is set in `main.dart`
- Clear browser cache

### Issue: Assets not loading

- Check asset paths in `pubspec.yaml`
- Verify assets exist in `assets/` folder
- Clear CDN cache (wait 5-10 minutes)

### Issue: Old version still showing

- Clear browser cache
- Use incognito/private mode
- Check Firebase Console for active version
- CDN propagation can take a few minutes

## Environment-Specific Deployments

### Development

```bash
# Use preview channels
firebase hosting:channel:deploy dev
```

### Staging

```bash
# Use staging channel
firebase hosting:channel:deploy staging
```

### Production

```bash
# Standard production deployment
firebase deploy --only hosting
```

## Cost Considerations

Firebase Hosting pricing:

- **Storage**: First 10 GB free
- **Bandwidth**: First 360 MB/day free
- **Beyond free tier**: Pay as you go

Monitor usage in Firebase Console → Usage and billing

## Security

### SSL/TLS

- Automatic SSL certificate provided by Firebase
- HTTPS enforced by default

### Security Headers

Add to `firebase.json` for enhanced security:

```json
{
  "hosting": {
    "headers": [
      {
        "source": "**",
        "headers": [
          {
            "key": "X-Content-Type-Options",
            "value": "nosniff"
          },
          {
            "key": "X-Frame-Options",
            "value": "DENY"
          }
        ]
      }
    ]
  }
}
```

---

**Deployment Guide Version**: 1.0  
**Last Updated**: December 2025  
**Current Production Version**: 1.0.0+1
