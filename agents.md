# Flutter Project Setup Guide

## 🎯 Project Overview

This is a Flutter mobile application for student management with features like:

- Dashboard with announcements carousel
- Student ID card with animations
- Profile management
- Notice board
- Multimedia chat
- Payment integration
- Account switching

## 🛠️ Environment Requirements

- **Flutter SDK** (3.35.1 or compatible)
- **Dart SDK** (included with Flutter)
- **Android SDK** for Android builds
- **VS Code** with Flutter extension (recommended)

## 📦 Dependencies

- **State Management:** Riverpod
- **UI Components:** Material Design 3
- **Animations:** Flutter Animate
- **Authentication:** Google Sign-In
- **Storage:** SharedPreferences
- **Media:** Image picker, video player
- **Networking:** HTTP client

## 🚀 Build Commands

```bash
# Run the app
flutter run

# Build Android APK
flutter build apk

# Build for web
flutter build web

# Run tests
flutter test

# Analyze code
flutter analyze
```

## 🔧 Common Setup Commands

```bash
# Install dependencies
flutter pub get

# Clean build cache
flutter clean

# Update dependencies
flutter pub upgrade

# Check environment
flutter doctor
```

## 🐛 Common Issues & Solutions

### Android Build Errors

```bash
# Clean everything and rebuild
flutter clean
cd android && ./gradlew clean
cd .. && flutter pub get
```

### Plugin Conflicts

```bash
# Update specific plugin
flutter pub upgrade [plugin_name]

# Update all plugins
flutter pub upgrade
```

### IDE Issues

- Restart VS Code/Android Studio
- Run "Dart: Restart Analysis Server"
- Invalidate caches and restart

## 📁 Project Structure

```
lib/
├── core/           # Core functionality
│   ├── models/     # Data models
│   ├── providers/  # Riverpod providers
│   ├── services/   # Business logic
│   └── utils/      # Utility functions
├── presentation/   # UI layer
│   ├── screens/    # App screens
│   ├── widgets/    # Reusable widgets
│   └── theme/      # App theming
└── main.dart       # App entry point
```

## 🎨 Key Features

- **Responsive Design:** Material Design 3
- **Dark/Light Theme:** Theme switching
- **Animations:** Custom ID card animations
- **State Management:** Riverpod providers
- **Multi-account:** Account switching
- **Offline Support:** Local data persistence

## 🔍 Development Tips

- Use `flutter analyze` to check code quality
- Run `flutter test` before committing
- Check `pubspec.yaml` for dependency versions
- Use `flutter doctor` to verify environment
- Monitor build logs for any warnings

## 📱 Supported Platforms

- **Android:** Primary target
- **iOS:** Compatible (if needed)
- **Web:** Basic support

## 🚀 Getting Started

1. Run `flutter pub get` to install dependencies
2. Use `flutter run` to start development
3. Check `flutter doctor` for any issues
4. Use `flutter analyze` for code quality
