# 🚀 AuraMusixAI - Setup Guide

## 📋 Prerequisites

### Required Software
- ✅ Flutter SDK 3.38.5 or higher
- ✅ Dart SDK 3.9.10 or higher
- ✅ Android Studio / VS Code
- ✅ Git

### Platform-Specific Requirements

#### Android Development
- Android SDK (API 21+)
- Android Emulator or Physical Device
- Java JDK 11+

#### iOS Development (macOS only)
- Xcode 14+
- CocoaPods
- iOS Simulator or Physical Device

---

## 📦 Installation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/AuraMusixAI.git
cd AuraMusixAI
```

### 2. Navigate to Flutter App

```bash
cd flutter_app
```

### 3. Install Flutter Dependencies

```bash
flutter pub get
```

### 4. Generate Code (JSON Serialization)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🔑 API Configuration

### Step 1: Get Mubert API Credentials

1. **Contact Mubert Team**
   - Email: `business@mubert.com`
   - Subject: "API Access Request for AuraMusixAI"
   - Mention:
     - Your use case
     - Expected user base
     - Desired features (TTM, ITM, streaming, etc.)

2. **Receive Credentials**
   You will receive:
   - `COMPANY_ID`
   - `LICENSE_TOKEN`
   - `LICENSE_ID`
   - Initial `CUSTOMER_ID` and `ACCESS_TOKEN`

### Step 2: Configure API Keys

#### Option A: Direct Configuration (Development Only)

Edit `lib/config/mubert_config.dart`:

```dart
class MubertConfig {
  // Replace with your actual credentials
  static const String companyId = 'your_company_id_here';
  static const String licenseToken = 'your_license_token_here';
  static const String licenseId = 'your_license_id_here';
  
  static String customerId = 'your_customer_id_here';
  static String accessToken = 'your_access_token_here';
}
```

⚠️ **WARNING**: Never commit real credentials to version control!

#### Option B: Environment Variables (Recommended)

1. Create `.env` file in `flutter_app/`:

```env
MUBERT_COMPANY_ID=your_company_id
MUBERT_LICENSE_TOKEN=your_license_token  
MUBERT_LICENSE_ID=your_license_id
MUBERT_CUSTOMER_ID=your_customer_id
MUBERT_ACCESS_TOKEN=your_access_token
```

2. Add `.env` to `.gitignore`:

```gitignore
.env
.env.*
```

3. Install `flutter_dotenv`:

```bash
flutter pub add flutter_dotenv
```

4. Load environment variables in `main.dart`:

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const AuraMusixAI());
}
```

5. Update `mubert_config.dart`:

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MubertConfig {
  static String get companyId => dotenv.env['MUBERT_COMPANY_ID'] ?? '';
  static String get licenseToken => dotenv.env['MUBERT_LICENSE_TOKEN'] ?? '';
  static String get licenseId => dotenv.env['MUBERT_LICENSE_ID'] ?? '';
  static String get customerId => dotenv.env['MUBERT_CUSTOMER_ID'] ?? '';
  static String get accessToken => dotenv.env['MUBERT_ACCESS_TOKEN'] ?? '';
}
```

---

## 🎨 Asset Setup

### 1. Download Required Fonts

#### Poppins Font
1. Go to [Google Fonts - Poppins](https://fonts.google.com/specimen/Poppins)
2. Download: Regular, Medium, SemiBold, Bold
3. Place in `assets/fonts/`

#### Inter Font
1. Go to [Google Fonts - Inter](https://fonts.google.com/specimen/Inter)
2. Download: Regular, Medium, Bold
3. Place in `assets/fonts/`

### 2. Create Logo & Images

Create or download:
- `assets/images/logo.png` (512x512)
- `assets/images/logo_circle.png` (512x512, circular)
- `assets/images/banner.png` (1200x400)
- `assets/images/placeholder_album.png` (300x300)

### 3. Add Lottie Animations (Optional)

Download from [LottieFiles](https://lottiefiles.com/):
- `assets/animations/loading.json`
- `assets/animations/music_wave.json`
- `assets/animations/generating.json`

---

## 🏗️ Project Structure Setup

### Create Required Directories

```bash
cd flutter_app

# Create asset directories
mkdir -p assets/{images,icons,animations,fonts}

# Create lib directories
mkdir -p lib/{config,core,data,domain,models,services,providers,presentation}
mkdir -p lib/core/{constants,errors,network,utils}
mkdir -p lib/data/{datasources,models,repositories}
mkdir -p lib/domain/{entities,repositories,usecases}
mkdir -p lib/presentation/{screens,widgets,theme}
mkdir -p lib/presentation/screens/{home,generate,library,streaming,player,playlist,settings,onboarding}
mkdir -p lib/presentation/widgets/{common,track,player,generation}
```

---

## 🔧 Platform-Specific Setup

### Android Configuration

1. **Update `android/app/build.gradle`**:

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.auramusixai.app"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
}
```

2. **Update `AndroidManifest.xml`**:

```xml
<manifest>
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
        android:maxSdkVersion="32"/>
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
        android:maxSdkVersion="32"/>
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    
    <application
        android:label="AuraMusixAI"
        android:icon="@mipmap/ic_launcher"
        android:usesCleartextTraffic="false">
        <!-- ... -->
    </application>
</manifest>
```

### iOS Configuration

1. **Update `ios/Runner/Info.plist`**:

```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <false/>
</dict>
<key>UIBackgroundModes</key>
<array>
    <string>audio</string>
</array>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for voice commands</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access to upload images for music generation</string>
```

---

## 🎵 Audio Service Setup

### Android Audio Service

1. **Create `AudioService` configuration**

Update `android/app/src/main/AndroidManifest.xml`:

```xml
<service android:name="com.ryanheise.audioservice.AudioService"
    android:foregroundServiceType="mediaPlayback"
    android:exported="true"
    tools:ignore="Instantiatable">
    <intent-filter>
        <action android:name="android.media.browse.MediaBrowserService" />
    </intent-filter>
</service>

<receiver android:name="com.ryanheise.audioservice.MediaButtonReceiver"
    android:exported="true">
    <intent-filter>
        <action android:name="android.intent.action.MEDIA_BUTTON" />
    </intent-filter>
</receiver>
```

---

## 🧪 Verify Installation

### Run Health Check

```bash
# Check Flutter installation
flutter doctor -v

# Verify dependencies
flutter pub get

# Run analyzer
flutter analyze

# Run tests (when available)
flutter test
```

### Test Build

```bash
# Android
flutter build apk --debug

# iOS (macOS only)
flutter build ios --debug --no-codesign
```

---

## 🚀 Running the App

### Development Mode

```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Run with hot reload
flutter run --hot
```

### Release Mode

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (requires Mac)
flutter build ios --release
```

---

## 🐛 Troubleshooting

### Common Issues

#### 1. "API NOT CONFIGURED" Error

**Solution**: Ensure Mubert API credentials are properly set in `mubert_config.dart` or `.env`

```bash
# Check configuration
flutter run --dart-define=DEBUG_API_CONFIG=true
```

#### 2. Build Failures

**Solution**:
```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Rebuild
flutter run
```

#### 3. JSON Serialization Errors

**Solution**:
```bash
# Regenerate code
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 4. Audio Playback Issues

**Solution**:
- Verify permissions in AndroidManifest.xml / Info.plist
- Check internet connectivity
- Ensure audio URLs are valid and not expired

#### 5. Dependency Conflicts

**Solution**:
```bash
# Update dependencies
flutter pub upgrade

# Check for conflicts
flutter pub outdated
```

---

## 📝 Environment-Specific Configuration

### Development Environment

```dart
// lib/config/app_config.dart
class AppConfig {
  static const bool isProduction = false;
  static const bool enableLogging = true;
  static const bool enableDebugBanner = true;
}
```

### Production Environment

```dart
class AppConfig {
  static const bool isProduction = true;
  static const bool enableLogging = false;
  static const bool enableDebugBanner = false;
}
```

---

## 🔒 Security Best Practices

### 1. Secure API Credentials

```bash
# Never commit these files
echo ".env" >> .gitignore
echo "lib/config/*_secret.dart" >> .gitignore
```

### 2. Enable ProGuard (Android)

Update `android/app/build.gradle`:

```gradle
buildTypes {
    release {
        minifyEnabled true
        shrinkResources true
        proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
}
```

### 3. Code Obfuscation

```bash
flutter build apk --obfuscate --split-debug-info=build/debug-info
```

---

## 📊 Performance Optimization

### 1. Enable Multidex (Android)

`android/app/build.gradle`:

```gradle
defaultConfig {
    multiDexEnabled true
}
```

### 2. Optimize Images

```bash
# Install image optimization tool
flutter pub add flutter_image_compress

# Compress assets
flutter pub run flutter_image_compress
```

### 3. Lazy Loading

Implement in screens:

```dart
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
```

---

## 📱 Testing Configuration

### Unit Tests

```bash
flutter test test/unit/
```

### Widget Tests

```bash
flutter test test/widgets/
```

### Integration Tests

```bash
flutter test integration_test/
```

---

## 🎯 Next Steps

After setup:

1. ✅ Verify API connection
2. ✅ Test track generation
3. ✅ Test music playback
4. ✅ Customize UI theme
5. ✅ Add your own assets
6. ✅ Build and test on real device

---

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Mubert API Docs](https://music-api.mubert.com/api/v3/swagger)
- [Just Audio Guide](https://pub.dev/packages/just_audio)
- [Provider State Management](https://pub.dev/packages/provider)

---

## 🤝 Getting Help

- Check `MUBERT_API.md` for API details
- Review `PROJECT_STRUCTURE.md` for architecture
- Open GitHub issue for bugs
- Join Discord community (link in README)

---

<div align="center">

**Setup Complete! 🎉 You're Ready to Build!**

**Happy Coding! 🎵**

</div>
