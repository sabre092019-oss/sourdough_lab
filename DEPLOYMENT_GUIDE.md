# SOURDOUGH LAB - DEPLOYMENT GUIDE

## Pre-Deployment Checklist

### General
- [ ] Update version in `pubspec.yaml`
- [ ] Update build number in `pubspec.yaml`
- [ ] Test on physical device (Android & iOS)
- [ ] Test on multiple screen sizes
- [ ] Test offline functionality
- [ ] Performance testing (loading time < 3s)
- [ ] Battery consumption testing
- [ ] Data usage testing
- [ ] Check for memory leaks
- [ ] Update CHANGELOG.md
- [ ] Run `flutter analyze`
- [ ] Run `flutter test`

### Code Quality
- [ ] No lint warnings: `flutter analyze`
- [ ] No console errors in logs
- [ ] Remove debug prints and debugPrintBeginFrame
- [ ] Remove temporary code
- [ ] Verify all constants are defined
- [ ] Check for hardcoded values
- [ ] Verify string localization

### Security
- [ ] Remove test/mock Firebase credentials
- [ ] Enable Firestore security rules
- [ ] Enable Storage security rules
- [ ] Review authentication flow
- [ ] Check for sensitive data leaks
- [ ] Verify password hashing
- [ ] Check API key security
- [ ] Verify HTTPS only

### UI/UX
- [ ] Test dark mode (if supported)
- [ ] Test with accessibility settings enabled
- [ ] Verify all images load correctly
- [ ] Check font rendering
- [ ] Verify animations smoothness
- [ ] Test keyboard navigation
- [ ] Test with various text sizes
- [ ] Verify status bar appearance

### Firebase
- [ ] Setup production Firebase project
- [ ] Configure security rules
- [ ] Setup Firestore indexes
- [ ] Configure FCM settings
- [ ] Setup Analytics
- [ ] Setup Crashlytics
- [ ] Verify quotas and limits

## Android Deployment

### 1. Build Configuration

**Update `android/app/build.gradle`:**
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.sabreworkshop.sourdoughlab"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
    
    signingConfigs {
        release {
            keyAlias 'sourdough-lab-key'
            keyPassword 'YOUR_KEY_PASSWORD'
            storeFile file('sourdough-lab.jks')
            storePassword 'YOUR_STORE_PASSWORD'
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}
```

### 2. Generate Keystore

```bash
keytool -genkey -v -keystore sourdough-lab.jks \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -alias sourdough-lab-key
```

### 3. Build APK/AAB

**Development Build:**
```bash
flutter build apk --debug
```

**Release Build (APK):**
```bash
flutter build apk --release
```

**Release Build (AAB - Recommended):**
```bash
flutter build appbundle --release
```

### 4. Google Play Store Setup

**Create Google Play Developer Account:**
1. Go to https://play.google.com/console
2. Pay $25 registration fee
3. Create new app
4. Fill app details:
   - App name: Sourdough Lab
   - Default language: Indonesian
   - App category: Food & Drink
   - Content rating: For all ages

**App Store Listing:**
- Add short description (80 chars max)
- Add full description (4000 chars max)
- Add 2 screenshots minimum per device type
- Add promo video (optional)
- Add feature graphic (1024x500 px)
- Add icon (512x512 px)
- Add promo images (1024x500 px)

**Pricing & Distribution:**
- Select countries
- Price: Decide on pricing strategy
- Content rating: Obtain ratings

**Release Management:**
1. Build AAB (see above)
2. Upload to Google Play Console
3. Review automatically
4. Schedule release date
5. Gradual rollout (start with 5% users)

**Monitor After Release:**
- Check crash reports in Firebase Crashlytics
- Monitor ratings and reviews
- Check analytics
- Fix issues quickly

### Android Security Checklist
- [ ] Code obfuscation enabled (ProGuard/R8)
- [ ] Resource shrinking enabled
- [ ] No debug symbols in release
- [ ] API keys not hardcoded
- [ ] Keystore secured and backed up
- [ ] Min SDK >= 21
- [ ] No dangerous permissions in release
- [ ] Network security config in place

## iOS Deployment

### 1. Xcode Configuration

**Update `ios/Runner/Info.plist`:**
```xml
<dict>
    <key>CFBundleName</key>
    <string>Sourdough Lab</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0.0</string>
    <key>NSCameraUsageDescription</key>
    <string>Sourdough Lab membutuhkan akses ke kamera untuk mengunggah foto resep dan baking journal</string>
    <key>NSPhotoLibraryUsageDescription</key>
    <string>Sourdough Lab membutuhkan akses ke galeri untuk mengunggah foto</string>
    <key>NSPhotoLibraryAddOnlyUsageDescription</key>
    <string>Sourdough Lab membutuhkan izin untuk menyimpan foto ke galeri</string>
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>Sourdough Lab menggunakan lokasi untuk menampilkan toko terdekat</string>
</dict>
```

### 2. Build Configuration

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Build iOS
flutter build ios --release
```

### 3. Create App Store Connect Account

1. Go to https://appstoreconnect.apple.com
2. Create app record:
   - App name: Sourdough Lab
   - Bundle ID: com.sabreworkshop.sourdoughlab
   - Platform: iOS
   - Category: Food & Drink

### 4. Build and Upload

**Using Xcode:**
```bash
# Open Xcode
open ios/Runner.xcworkspace

# Select Generic iOS Device
# Product > Archive
# Distribute App > App Store Connect
# Follow upload wizard
```

**Using Command Line:**
```bash
# Build for App Store
flutter build ios --release

# Upload using Transporter
# Download from App Store Connect
# Transporter.app
# Add .ipa file and upload
```

### 5. App Store Submission

**App Information:**
- App name: Sourdough Lab
- Subtitle: Modern Sourdough Community Platform
- Primary category: Food & Drink
- Keywords: sourdough, baking, bread, fermentation, komunitas
- Support URL: https://support.sabreworkshop.com
- Marketing URL: https://sourdoughlab.com
- Privacy Policy URL: https://sourdoughlab.com/privacy

**App Preview & Screenshots:**
- Upload 2-5 screenshots per device type
- Create app preview videos (optional)
- Minimum 440x440 pixels

**Ratings:**
- Medical/Health: No
- Gambling: No
- Horror/Violence: No
- Alcohol/Tobacco: No

**Build Selection:**
- Select build version
- Enter version number: 1.0.0
- Add What's New: "Initial release"

### iOS Security Checklist
- [ ] Code signing configured
- [ ] Bundle ID correct
- [ ] Provisioning profiles updated
- [ ] No debug symbols in release
- [ ] SSL pinning considered
- [ ] App Transport Security configured
- [ ] Privacy policy linked
- [ ] All permissions justified

## Web Deployment (Optional)

### Build Web
```bash
flutter build web --release
```

### Deploy to Firebase Hosting

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Deploy
firebase deploy --only hosting
```

## Post-Deployment

### 1. Monitoring
- Monitor Firebase Crashlytics
- Check Analytics dashboard
- Review user feedback
- Monitor performance metrics

### 2. Bug Fixes
- Identify critical bugs from crash reports
- Push hotfix updates quickly
- Test thoroughly before release

### 3. Updates
- Plan regular updates (monthly)
- Add new features based on user feedback
- Improve performance
- Update dependencies

### 4. Analytics Review
- Check daily active users (DAU)
- Monitor session duration
- Track feature usage
- Analyze user retention

## Version Management

### Semantic Versioning
- MAJOR.MINOR.PATCH (e.g., 1.0.0)
- MAJOR: Breaking changes
- MINOR: New features
- PATCH: Bug fixes

### Update pubspec.yaml
```yaml
version: 1.0.0+1  # version+buildNumber
```

## Rollback Procedure

### Play Store
1. Go to Release > Production
2. Select previous version
3. Click "Rollback to this version"

### App Store
1. Go to TestFlight > iOS Builds
2. Select previous version
3. Move to App Store
4. Submit for review

## Support & Maintenance

- Monitor crash reports daily
- Respond to user reviews
- Schedule regular updates
- Test with beta users
- Maintain security updates
- Update dependencies regularly

---

**Last Updated**: June 2024
