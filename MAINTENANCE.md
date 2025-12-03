# AARKA Web - Maintenance Guide

This guide covers ongoing maintenance, troubleshooting, and common issues for the AARKA web application.

## 📋 Table of Contents

1. [Regular Maintenance Tasks](#regular-maintenance-tasks)
2. [Dependency Updates](#dependency-updates)
3. [Performance Monitoring](#performance-monitoring)
4. [Common Issues](#common-issues)
5. [Troubleshooting Guide](#troubleshooting-guide)
6. [Backup and Recovery](#backup-and-recovery)
7. [Security Updates](#security-updates)
8. [Contact and Support](#contact-and-support)

## Regular Maintenance Tasks

### Daily Tasks

- [ ] Monitor Firebase Hosting usage
- [ ] Check Firebase Functions logs for errors
- [ ] Monitor contact form submissions
- [ ] Review any reported issues

### Weekly Tasks

- [ ] Review website performance metrics
- [ ] Check for security vulnerabilities
- [ ] Test contact form functionality
- [ ] Verify all pages load correctly
- [ ] Check browser console for errors

### Monthly Tasks

- [ ] Update Flutter dependencies
- [ ] Review Firebase usage and costs
- [ ] Backup configuration files
- [ ] Test deployment process
- [ ] Review and update documentation
- [ ] Run Lighthouse audit
- [ ] Check SEO metrics

### Quarterly Tasks

- [ ] Major dependency updates
- [ ] Security audit
- [ ] Performance optimization review
- [ ] User feedback review
- [ ] Update Flutter SDK to latest stable

## Dependency Updates

### Check for Updates

```bash
# Check outdated packages
flutter pub outdated

# Shows current, upgradable, and latest versions
```

### Update Dependencies

#### Minor Updates (Safe)

```bash
# Update to compatible versions
flutter pub upgrade

# Regenerate code
flutter pub run build_runner build --delete-conflicting-outputs

# Test the application
flutter run -d chrome
```

#### Major Updates (Requires Testing)

1. **Update pubspec.yaml**
   ```yaml
   dependencies:
     flutter_bloc: ^9.1.1  # Update version
   ```

2. **Get new version**
   ```bash
   flutter pub get
   ```

3. **Check for breaking changes**
   - Review package changelog
   - Check migration guides

4. **Update code if needed**
   - Fix any breaking changes
   - Update deprecated APIs

5. **Test thoroughly**
   ```bash
   flutter test
   flutter run -d chrome
   ```

6. **Commit changes**
   ```bash
   git add pubspec.yaml pubspec.lock
   git commit -m "Update dependencies"
   ```

### Critical Dependencies

Monitor these packages closely:

- **flutter_bloc**: State management
- **go_router**: Navigation
- **dio**: HTTP client
- **firebase_core**: Firebase integration
- **flex_color_scheme**: Theming

## Performance Monitoring

### Firebase Hosting Metrics

Access in Firebase Console → Hosting → Usage:

- **Bandwidth usage**: Monitor transfer limits
- **Storage used**: Check static file storage
- **Requests**: Track page views and API calls

### Lighthouse Audits

Run regular performance audits:

```bash
# In Chrome DevTools
# 1. Open the deployed website
# 2. Open DevTools (F12)
# 3. Go to Lighthouse tab
# 4. Run audit for Performance, Accessibility, Best Practices, SEO
```

Target scores:
- Performance: 90+
- Accessibility: 90+
- Best Practices: 90+
- SEO: 90+

### Page Load Monitoring

Monitor these metrics:
- First Contentful Paint (FCP): < 1.8s
- Largest Contentful Paint (LCP): < 2.5s
- Time to Interactive (TTI): < 3.8s
- Cumulative Layout Shift (CLS): < 0.1

### Optimization Tips

If performance degrades:

1. **Optimize images**
   ```bash
   # Use WebP format
   # Compress images before adding to assets/
   ```

2. **Lazy load components**
   ```dart
   // Use lazy loading for routes
   builder: (context, state) => LazyLoadedPage(),
   ```

3. **Minimize JavaScript size**
   ```bash
   # Use --split-debug-info for smaller builds
   flutter build web --release --split-debug-info=build/debug_info
   ```

## Common Issues

### Issue 1: Contact Form Not Submitting

**Symptoms**: Form submission fails, no response

**Possible Causes**:
- Firebase Functions offline
- Network connectivity issue
- CORS error
- Invalid form data

**Solution**:
```bash
# 1. Check Firebase Functions logs
firebase functions:log

# 2. Test API endpoint directly
curl -X POST https://us-central1-aarka-projects.cloudfunctions.net/contactFormHandler \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","email":"test@test.com","message":"Test"}'

# 3. Verify Firebase Functions are deployed
firebase functions:list
```

### Issue 2: Routing Not Working

**Symptoms**: 404 error on direct URL access, routes work only when navigating from home

**Possible Causes**:
- Missing rewrites in firebase.json
- PathUrlStrategy not set

**Solution**:
1. Check `firebase.json`:
   ```json
   "rewrites": [
     {
       "source": "**",
       "destination": "/index.html"
     }
   ]
   ```

2. Verify in `main.dart`:
   ```dart
   setUrlStrategy(PathUrlStrategy());
   ```

3. Redeploy:
   ```bash
   firebase deploy --only hosting
   ```

### Issue 3: Theme Toggle Not Working

**Symptoms**: Theme doesn't change when toggled

**Possible Causes**:
- AppBloc not registered
- State not updating
- BlocBuilder not rebuilding

**Solution**:
1. Check BLoC registration in `main.dart`
2. Verify event is being dispatched:
   ```dart
   context.read<AppBloc>().add(ToggleTheme());
   ```
3. Check BlocBuilder buildWhen:
   ```dart
   buildWhen: (previous, current) => 
       previous.isDarkMode != current.isDarkMode,
   ```

### Issue 4: Build Fails

**Symptoms**: `flutter build web` fails with errors

**Common Solutions**:
```bash
# Solution 1: Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter build web --release

# Solution 2: Clear cache
flutter pub cache repair
flutter pub get

# Solution 3: Update Flutter
flutter upgrade
flutter doctor
```

### Issue 5: Assets Not Loading

**Symptoms**: Images or fonts not displaying

**Solution**:
1. Check `pubspec.yaml`:
   ```yaml
   assets:
     - assets/
     - assets/logo.svg
   ```

2. Verify file paths are correct
3. Run `flutter clean && flutter pub get`
4. Rebuild: `flutter build web --release`

## Troubleshooting Guide

### Debugging Tools

#### 1. Flutter DevTools

```bash
# Run with DevTools
flutter run -d chrome --devtools

# Access at the URL shown in console
```

#### 2. Browser Console

- Open Chrome DevTools (F12)
- Check Console tab for JavaScript errors
- Check Network tab for failed requests

#### 3. Firebase Console

- Monitor Functions logs
- Check Hosting deployment status
- Review usage metrics

### Logging

Enable detailed logging:

```dart
// In app_constants.dart
static final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 8,
    lineLength: 120,
    colors: true,
    printEmojis: true,
  ),
);

// Usage
AppConstants.logger.d('Debug message');
AppConstants.logger.e('Error message');
```

### Common Error Messages

#### "Failed to load resource: net::ERR_FAILED"

- Check internet connection
- Verify resource URL is correct
- Check CORS configuration

#### "Cannot find module"

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

#### "Type 'X' is not a subtype of type 'Y'"

- Update generated files
- Check for breaking changes in dependencies
- Verify state classes match expected types

## Backup and Recovery

### Files to Backup

Regular backups of:

1. **Configuration Files**
   - `pubspec.yaml`
   - `firebase.json`
   - `.firebaserc`
   - `analysis_options.yaml`

2. **Source Code**
   - Entire `lib/` folder
   - `assets/` folder
   - Platform-specific config (android/, ios/, web/)

3. **Documentation**
   - All `.md` files
   - README, SETUP, etc.

### Backup Process

```bash
# Create backup
git tag -a backup-$(date +%Y%m%d) -m "Backup $(date +%Y-%m-%d)"
git push origin --tags

# Or manual backup
tar -czf aarkaweb-backup-$(date +%Y%m%d).tar.gz \
  lib/ assets/ pubspec.yaml firebase.json *.md
```

### Recovery Process

```bash
# From Git tag
git checkout backup-20241203

# From backup archive
tar -xzf aarkaweb-backup-20241203.tar.gz

# Restore and rebuild
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter build web --release
```

### Firebase Hosting Rollback

```bash
# List deployment history
firebase hosting:releases:list

# Rollback via Firebase Console
# Hosting → Release history → Select version → Rollback
```

## Security Updates

### Regular Security Checks

1. **Dependency Vulnerabilities**
   ```bash
   flutter pub outdated --no-dependency-overrides
   # Update packages with known vulnerabilities
   ```

2. **Firebase Security Rules**
   - Review Firebase Console → Database → Rules
   - Test security rules regularly

3. **API Security**
   - Monitor Firebase Functions for unusual activity
   - Review API logs for suspicious patterns

### Security Best Practices

- [ ] Keep Flutter SDK updated
- [ ] Update dependencies regularly
- [ ] Use HTTPS only (enforced by Firebase)
- [ ] Validate all user inputs
- [ ] Monitor Firebase usage for anomalies
- [ ] Keep Firebase API keys secure
- [ ] Review and update security rules

### Incident Response

If security issue detected:

1. **Immediate**
   - Document the issue
   - Assess impact
   - Rollback if needed

2. **Short-term**
   - Fix vulnerability
   - Test fix thoroughly
   - Deploy update

3. **Long-term**
   - Update security procedures
   - Implement monitoring
   - Document lessons learned

## Contact and Support

### Development Team

For technical issues or questions:
- Repository: https://github.com/rajajanarthanan/aarkaweb
- Create an issue on GitHub for bugs or feature requests

### Firebase Support

- Firebase Console: https://console.firebase.google.com/project/aarka-projects
- Firebase Documentation: https://firebase.google.com/docs
- Firebase Support: Available through Firebase Console

### Flutter Support

- Flutter Documentation: https://flutter.dev/docs
- Flutter Community: https://flutter.dev/community
- Stack Overflow: Tag questions with `flutter`

### Escalation Path

1. **Development Issues**: Check documentation, search GitHub issues
2. **Deployment Issues**: Review Firebase Console logs
3. **Critical Issues**: Contact development team directly
4. **Security Issues**: Report immediately to development team

## Maintenance Checklist

### Pre-Deployment

- [ ] All tests pass
- [ ] No console errors
- [ ] Performance audit passed
- [ ] Responsive design verified
- [ ] Cross-browser testing done
- [ ] SEO metadata updated
- [ ] Documentation updated

### Post-Deployment

- [ ] Verify production URL loads
- [ ] Test all pages and routes
- [ ] Verify contact form works
- [ ] Check theme toggle
- [ ] Monitor Firebase logs
- [ ] Check for console errors
- [ ] Verify analytics tracking

### Monthly Review

- [ ] Review Firebase usage
- [ ] Check dependency updates
- [ ] Review performance metrics
- [ ] Update documentation
- [ ] Backup configuration
- [ ] Security audit
- [ ] Review user feedback

---

**Maintenance Guide Version**: 1.0  
**Last Updated**: December 2025  
**Maintained By**: Agentiq Minds LLP
