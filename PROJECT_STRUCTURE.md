# Student App – Comprehensive Project Structure and Architecture Guide

This document provides a detailed explanation of the Student App's architecture, component relationships, and functionality. It serves as a complete reference for understanding how each part of the codebase works together.

## 📋 Recent Updates & Features

### ✅ Completed Features

- **Animated Navigation Bar**: Premium animated bottom navigation with elastic bounce effects and smooth transitions
  - Scale animations on icon tap (1.2x with elastic curve)
  - Fade transitions between selected/unselected states
  - Blue indicator background for selected items
  - Ready for Lottie animation upgrade (commented integration points)
  - Optimized for older devices with performance-first approach
- **Success Screen Animation Optimization**: Full Lottie animation playback with smooth navigation
  - Complete animation playback without premature cutoff
  - Optimized render cache for better performance on older devices
  - Fade-only transition to dashboard (no slide lag)
  - Proper timing with 400ms post-animation delay
- **Account Selection Performance**: Optimized loading and navigation flow
  - Reduced loading duration from 1.6s to 1s
  - Simplified button animations for smoother transitions
  - Immediate navigation without unnecessary delays
- **WhatsApp-Style Chat Features**: Complete implementation of modern chat functionality with date separators, message selection, and copy functionality
- **Date Separators in Chat**: Added "Today", "Yesterday", and specific date separators in multimedia chat screens with custom styling
- **Message Selection System**: Long-press to select messages with visual feedback and multi-selection support (up to 2 messages for copy)
- **Copy Message Functionality**: WhatsApp-style copy with AppBar integration and automatic deselection after copying
- **Custom Toast Notifications**: Replaced SnackBar with subtle, floating toast messages for copy confirmations
- **Enhanced Message Models**: Extended Message model with date field for better chat organization
- **Home Screen UI Cleanup**: Removed decorative lines under notice cards in academics, sports, and general sections
- **Complete Profile Functionality**: All profile screens implemented with full functionality
- **Login Page Redesign**: Modern Material 3 design with theme-aware styling and updated Google logo
- **120Hz Refresh Rate Support**: Performance optimization for high refresh rate displays
- **Account Selection Enhancement**: Improved account switching with better UX
- **Comprehensive Testing Suite**: Extensive test coverage for all new features
- **Scroll Physics Optimization**: Fixed infinite scrolling issues across all screens with `ClampingScrollPhysics`
- **Profile Image Integration**: Updated profile images across home screen, profile screen, and account switching with proper fallback handling
- **Payment System Redesign**: Complete overhaul of payment flow with QR code integration and status management
- **Personal Details UI Redesign**: Clean, read-only interface with improved typography and contrast
- **Notification Badge Optimization**: Replaced number badges with clean dot indicators for better UX
- **Google Logo Integration**: Updated login screen with proper Google "G" logo asset (`assets/images/G.png`)
- **UI/UX Enhancements**: Improved typography, spacing, and visual hierarchy across multiple screens
- **Skeleton Loader Optimization**: Disconnected skeleton loaders for immediate navigation while preserving them for future backend integration
- **Feature Naming Consistency**: Renamed "Results" to "Academics" across explore screen and related components for consistency with home screen
- **Notification Settings Optimization**: Removed popup feedback for notification toggles to provide cleaner user experience
- **Scroll Physics Standardization**: Implemented consistent `ClampingScrollPhysics` across all scrollable widgets to prevent infinite scrolling
- **Profile Avatar Fallback**: Added placeholder avatar display when no profile image is available across all profile-related screens
- **Enhanced Account Switching**: Improved profile image handling and fallback display in account switching interfaces
- **Custom Icons Integration**: Replaced generic icons with custom generated icons in notices/announcements section
- **Enhanced AnnouncementCard**: Implemented larger icons (48x48) with clean underline category styling and bright colors
- **App Startup Crash Fix**: Resolved dependOnInheritedWidgetOfExactType error by removing early MediaQuery/Theme access

### 🔧 Latest Implementations

- **Premium Animated Navigation Bar**: Custom animated bottom navigation with elastic bounce effects
  - New widget: `AnimatedNavBarItem` with scale animations and smooth transitions
  - Blue indicator background for selected items
  - Optimized for older devices with efficient animation controllers
  - Ready for Lottie animation upgrade with commented integration points
  - Complete guide: `ANIMATED_NAV_BAR_GUIDE.md`
- **Success Screen Animation Optimization**: Full Lottie animation playback with smooth navigation
  - Optimized render cache (`RenderCache.drawingCommands`) for better performance
  - Changed filter quality to medium for balance between quality and performance
  - Added `LottieOptions(enableMergePaths: false)` to reduce processing overhead
  - Fade-only transition to dashboard (removed laggy slide animation)
  - 400ms post-animation delay for smooth visual transition
- **Account Selection Performance Improvements**: Faster, smoother user experience
  - Reduced loading duration from 1.6s to 1s
  - Simplified button AnimatedSwitcher (removed ScaleTransition, kept FadeTransition)
  - Immediate navigation without unnecessary delays
- **WhatsApp-Style Chat System**: Complete overhaul of multimedia chat functionality with modern UX patterns
- **Date Separator Widget**: New `ChatDateSeparator` widget with custom styling (0xFF13181C background, 0xFF91969A text)
- **Message Selection Enhancement**: Custom long-press duration (300ms) for faster, more responsive message selection
- **Multi-Message Selection**: Support for selecting multiple messages with visual feedback and copy limits
- **AppBar Integration**: Dynamic AppBar that shows selection count and conditional copy options
- **Custom Toast System**: Floating overlay-based toast notifications replacing standard SnackBar
- **Message Model Extension**: Added date field to Message model for better chat organization
- **Home Screen Cleanup**: Removed decorative lines under notice cards for cleaner appearance
- **Custom Icons Integration**: Added iconAsset field to Announcement model and mapped categories to custom icons (academics.png, sports.png, general.png)
- **Enhanced AnnouncementCard**: Implemented larger icons (48x48 container with 4px padding), clean underline category styling with bright colors
- **App Startup Crash Fix**: Removed problematic MediaQuery and Theme access during widget initialization in main.dart and splash screen
- **Color System Enhancement**: Added bright vibrant colors for category underlines - Indigo (#4F46E5), Emerald Green (#10B981), Purple (#8B5CF6), Blue (#3B82F6)
- **Integration Test Fix**: Commented out integration_test dependency to prevent release build issues
- **Scroll Physics Fixes**: Implemented `ClampingScrollPhysics` to prevent infinite scrolling on home, explore, profile, and all other scrollable screens
- **Profile Image Fallback System**: Added consistent placeholder avatar display across home screen, profile screen, and account switching
- **Skeleton Loader Disconnection**: Replaced `GifGateRoute` with `MaterialPageRoute` for immediate navigation across all screens
- **Navigation Optimization**: Removed skeleton builder parameters while preserving skeleton components for future use
- **Google Logo Update**: Replaced text-based Google "G" with actual image asset (`assets/images/G.png`)
- **Profile Management Screens**: Personal Details, Notification Settings, Privacy & Security, About DigiSchool
- **Enhanced Login Screen**: Updated Google sign-in button with proper logo and improved text styling
- **Account Switching**: Improved profile image handling across all account switching interfaces
- **Enhanced login and account selection screens** with faster, theme-aware animations
- **Updated splash screen**: parallel initialization (Hive, display mode) + minimum display time
- **Success screen migrated to Lottie animation** with auto-navigation
- **Payment System Overhaul**: Complete redesign with QR code integration, UPI deep linking, and status management
- **Performance-optimized providers and utilities**
- **Comprehensive error handling and loading states**
- **Form validation and data persistence**
- **Personal Details Screen Redesign**: Simplified read-only interface with improved readability and contrast
- **Notification Badge Redesign**: Replaced number indicators with clean, minimal dot badges
- **UI/UX Improvements**: Enhanced typography, spacing, and visual hierarchy across profile screens
- **Home Screen Notification Badge**: Updated to use clean dot indicators instead of number badges
- **Typography and Contrast Improvements**: Enhanced readability across personal details and other screens
- **Feature Naming Standardization**: Updated explore screen to use "Academics" instead of "Results" for consistency
- **Skeleton Component Updates**: Renamed `ExamsSkeleton` to `AcademicsSkeleton` for future use
- **Notification Settings UX**: Removed SnackBar popups for cleaner toggle experience
- **Scroll Behavior Consistency**: Standardized scroll physics across entire application for consistent user experience

## 🏗️ Architecture Overview

The Student App follows a **layered architecture** with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                       │
│  Screens, Widgets, UI Components, Navigation, Animations   │
├─────────────────────────────────────────────────────────────┤
│                      CORE LAYER                            │
│  Providers, Services, Models, Utils, Theme, Router         │
├─────────────────────────────────────────────────────────────┤
│                   PLATFORM LAYER                           │
│  Android, iOS, Web, Desktop configurations                 │
├─────────────────────────────────────────────────────────────┤
│                     ASSETS LAYER                           │
│  Images, Icons, Animations, Fonts                          │
└─────────────────────────────────────────────────────────────┘
```

### 🚀 Navigation Architecture

The app implements an **optimized navigation system** designed for both current performance and future scalability:

#### Current Implementation

- **Immediate Navigation**: Uses `MaterialPageRoute` for fast, direct screen transitions
- **No Loading Delays**: Eliminates skeleton loading delays for instant user feedback
- **Consistent UX**: All screens follow the same navigation pattern (like Multimedia card)

#### Future-Ready Design

- **Skeleton Components Preserved**: All skeleton loaders (`skeletons.dart`) are intact and ready for backend integration
- **GifGateRoute Available**: Custom route system with skeleton loading capability preserved in `animated_routes.dart`
- **Easy Backend Integration**: Can seamlessly re-enable skeleton loaders when connecting to real APIs

#### Navigation Flow

```
User Tap → MaterialPageRoute → Immediate Screen Display
                    ↓
            (Future: Backend Integration)
                    ↓
User Tap → GifGateRoute → Skeleton Loading → Screen Display
```

### Comprehensive Project Structure Tree

```
newstd3/
├── 📁 android/                          # Android platform configuration
│   ├── app/
│   │   ├── build.gradle.kts
│   │   └── src/
│   │       ├── debug/AndroidManifest.xml
│   │       ├── main/
│   │       │   ├── AndroidManifest.xml
│   │       │   ├── kotlin/com/example/newstd/MainActivity.kt
│   │       │   └── res/                 # Android resources (drawables, mipmaps, values)
│   │       └── profile/AndroidManifest.xml
│   ├── build.gradle.kts
│   ├── gradle/
│   │   └── wrapper/
│   ├── gradle.properties
│   ├── gradlew
│   ├── gradlew.bat
│   ├── local.properties
│   ├── newstd_android.iml
│   └── settings.gradle.kts
│
├── 📁 assets/                           # Application assets
│   ├── animations/
│   │   ├── success_animation.zip       # Success screen Lottie animation
│   │   ├── nav_home.json              # (Future) Home navigation icon animation
│   │   ├── nav_explore.json           # (Future) Explore navigation icon animation
│   │   └── nav_profile.json           # (Future) Profile navigation icon animation
│   ├── icons/                          # Feature and subject icons
│   │   ├── academics.png
│   │   ├── biology.png
│   │   ├── document.png
│   │   ├── exams.png
│   │   ├── fees.png
│   │   ├── general.png
│   │   ├── glass_attendance.png
│   │   ├── glass_calendar.png
│   │   ├── glass_library.png
│   │   ├── glass_noticeboard.png
│   │   ├── glass_reports.png
│   │   ├── history.png
│   │   ├── homework.png
│   │   ├── maths.png
│   │   ├── multimedia.png
│   │   ├── physics.png
│   │   ├── spanish.png
│   │   ├── sports.png
│   │   ├── support.png
│   │   └── timtable1.png
│   └── images/                         # App images and logos
│       ├── chat_background.png
│       ├── DiGiSchool_logo.png
│       ├── female.png
│       ├── G.png
│       ├── male.png
│       └── school_logo.png
│
├── 📁 build/                           # Build artifacts (generated)
│   ├── app/
│   ├── connectivity_plus/
│   ├── file_picker/
│   ├── flutter_displaymode/
│   ├── flutter_native_splash/
│   ├── flutter_plugin_android_lifecycle/
│   ├── google_sign_in_android/
│   ├── image_picker_android/
│   ├── native_assets/
│   ├── open_file_android/
│   ├── package_info_plus/
│   ├── path_provider_android/
│   ├── permission_handler_android/
│   ├── printing/
│   ├── reports/
│   ├── share_plus/
│   ├── shared_preferences_android/
│   ├── sqflite_android/
│   ├── url_launcher_android/
│   └── video_player_android/
│
├── 📁 docs/                            # Documentation
│   └── 120hz_validation_report.md
│
├── 📁 ios/                             # iOS platform configuration
│   ├── Flutter/
│   │   ├── AppFrameworkInfo.plist
│   │   ├── Debug.xcconfig
│   │   ├── Release.xcconfig
│   │   └── Generated.xcconfig
│   ├── Runner/
│   │   ├── AppDelegate.swift
│   │   ├── Assets.xcassets/
│   │   ├── Base.lproj/
│   │   ├── GeneratedPluginRegistrant.h
│   │   ├── GeneratedPluginRegistrant.m
│   │   ├── Info.plist
│   │   └── Runner-Bridging-Header.h
│   ├── Runner.xcodeproj/
│   ├── Runner.xcworkspace/
│   └── RunnerTests/
│
├── 📁 lib/                             # Main application source code
│   ├── main.dart                       # Application entry point
│   ├── core/                          # Core application logic
│   │   ├── models/                    # Data models
│   │   │   ├── account_info.dart
│   │   │   ├── chat_model.dart
│   │   │   ├── dashboard_models.dart
│   │   │   ├── media_item_model.dart
│   │   │   ├── message_model.dart
│   │   │   ├── profile_models_example.dart
│   │   │   └── profile_models.dart
│   │   ├── providers/                 # State management providers
│   │   │   ├── account_switching_provider.dart
│   │   │   ├── auth_provider.dart
│   │   │   ├── chat_detail_provider.dart
│   │   │   ├── dashboard_provider.dart
│   │   │   ├── homework_provider.dart
│   │   │   ├── media_viewer_provider.dart
│   │   │   ├── multimedia_provider.dart
│   │   │   ├── notification_settings_provider.dart
│   │   │   ├── optimized_theme_provider.dart
│   │   │   ├── privacy_settings_provider.dart
│   │   │   ├── profile_provider.dart
│   │   │   ├── profile_providers.dart
│   │   │   └── theme_provider.dart
│   │   ├── router/                    # Navigation routing
│   │   │   └── app_router.dart
│   │   ├── services/                  # Business logic services
│   │   │   ├── account_management_service.dart
│   │   │   ├── display_config_service_simple.dart
│   │   │   ├── display_config_service.dart
│   │   │   └── file_download_service.dart
│   │   ├── theme/                     # App theming
│   │   │   ├── app_theme.dart
│   │   │   └── profile_theme_constants.dart
│   │   └── utils/                     # Utility functions
│   │       ├── account_switching_helper.dart
│   │       ├── avatar_utils.dart
│   │       ├── optimized_preferences.dart
│   │       ├── performance_monitor.dart
│   │       ├── performance_utils.dart
│   │       ├── profile_performance_monitor.dart
│   │       ├── subject_helper.dart
│   │       └── system_ui_helper.dart
│   └── presentation/                  # UI layer
│       ├── screens/                   # Application screens
│       │   ├── attendance/
│       │   │   └── attendance_screen.dart
│       │   ├── auth/                  # Authentication screens
│       │   │   ├── account_selection_screen.dart
│       │   │   ├── account_switched_screen.dart
│       │   │   ├── login_screen.dart
│       │   │   └── success_screen.dart
│       │   ├── calendar/
│       │   │   └── calendar_screen.dart
│       │   ├── dashboard/             # Main dashboard screens
│       │   │   ├── dashboard_screen.dart
│       │   │   ├── home_screen.dart
│       │   │   └── profile_screen.dart
│       │   ├── explore/
│       │   │   └── explore_screen.dart
│       │   ├── fees/                  # Payment and fees
│       │   │   ├── payment_page.dart
│       │   │   └── payment_success_screen.dart
│       │   ├── homework/
│       │   │   └── homework_todo_screen.dart
│       │   ├── multimedia/            # Chat and media features
│       │   │   ├── chat_detail_screen.dart
│       │   │   ├── media_viewer_screen.dart
│       │   │   └── multimedia_screen.dart
│       │   ├── notices/               # Notice board
│       │   │   ├── notice_board_screen.dart
│       │   │   └── notice_detail_screen.dart
│       │   ├── notifications/
│       │   │   └── notification_screen.dart
│       │   ├── profile/               # User profile management
│       │   │   ├── about_digischool_screen.dart
│       │   │   ├── notification_settings_screen.dart
│       │   │   ├── personal_details_screen.dart
│       │   │   ├── privacy_security_screen.dart
│       │   │   └── user_account_screen.dart
│       │   ├── splash/
│       │   │   └── splash_screen.dart
│       │   ├── support/               # Support and help
│       │   │   ├── create_ticket_screen.dart
│       │   │   ├── support_screen.dart
│       │   │   └── ticket_detail_screen.dart
│       │   └── timetable/
│       │       └── timetable_screen.dart
│       ├── utils/                     # UI utilities
│       │   └── animated_routes.dart
│       └── widgets/                   # Reusable UI components
│           ├── account_card.dart
│           ├── account_switcher_widget.dart
│           ├── animated_button.dart
│           ├── animated_nav_bar_item.dart  # NEW: Premium animated navigation bar item
│           ├── announcement_card.dart
│           ├── appearance_bottom_sheet.dart
│           ├── chat_date_separator.dart
│           ├── chat_list_item.dart
│           ├── chat_message_bubble.dart
│           ├── clean_category_filter.dart
│           ├── clean_feature_card.dart
│           ├── clean_search_bar.dart
│           ├── exams_results_card.dart
│           ├── explore_card.dart
│           ├── fees_card.dart
│           ├── flip_announcement_card.dart
│           ├── glassmorphism_card.dart
│           ├── homework_attachment_widget.dart
│           ├── homework_card.dart
│           ├── homework_todo_item.dart
│           ├── live_update_grid_item.dart
│           ├── live_update_item.dart
│           ├── loading_indicator_screen.dart
│           ├── manage_accounts_sheet.dart
│           ├── message_context_menu.dart
│           ├── multimedia_card.dart
│           ├── multimedia_item.dart
│           ├── notification_item.dart
│           ├── optimized_list_item.dart
│           ├── paid_tag.dart
│           ├── profile/               # Profile-specific widgets
│           │   ├── profile_error_widgets.dart
│           │   └── profile_loading_widgets.dart
│           ├── profile_menu_item.dart
│           ├── skeletons.dart
│           ├── student_id_card.dart
│           ├── student_menu_item.dart
│           ├── support_ticket_card.dart
│           └── timetable_period_card.dart
│
├── 📁 test/                           # Test files
│   ├── integration/                   # Integration tests
│   │   └── profile_loading_error_integration_test.dart
│   ├── models/                        # Model tests
│   │   ├── profile_models_comprehensive_test.dart
│   │   ├── profile_models_test.dart
│   │   └── profile_models_unit_test.dart
│   ├── navigation/                    # Navigation tests
│   │   ├── auth_flow_test.dart
│   │   └── home_navigation_test.dart
│   ├── performance/                   # Performance tests
│   │   ├── manual_120hz_validation.dart
│   │   ├── multimedia_scroll_performance_test.dart
│   │   ├── performance_test_utils.dart
│   │   ├── refresh_rate_performance_test.dart
│   │   └── simple_120hz_validation_test.dart
│   ├── permissions/                   # Permission tests
│   │   └── notification_permission_test.dart
│   ├── providers/                     # Provider tests
│   │   ├── notification_settings_provider_test.dart
│   │   ├── privacy_settings_provider_test.dart
│   │   └── profile_provider_test.dart
│   ├── screens/                       # Screen tests
│   │   ├── about_digischool_screen_test.dart
│   │   ├── account_selection_screen_test.dart
│   │   ├── auth/
│   │   │   └── login_screen_test.dart
│   │   ├── notification_settings_screen_test.dart
│   │   ├── personal_details_screen_test.dart
│   │   └── privacy_security_screen_test.dart
│   ├── validation/                    # Validation tests
│   │   └── form_validation_test.dart
│   ├── widgets/                       # Widget tests
│   │   ├── account_card_test.dart
│   │   └── profile_loading_error_test.dart
│   ├── account_switching_test.dart
│   ├── display_config_service_test.dart
│   ├── login_flow_test.dart
│   ├── main_app_refresh_rate_test.dart
│   ├── refresh_rate_error_handling_test.dart
│   ├── refresh_rate_integration_test.dart
│   └── simple_account_test.dart
│
├── 📁 web/                            # Web platform configuration
│   ├── favicon.png
│   ├── icons/
│   ├── index.html
│   ├── manifest.json
│   └── splash/
│
├── 📁 windows/                        # Windows platform configuration
│   ├── CMakeLists.txt
│   ├── flutter/
│   └── runner/
│
├── 📁 linux/                          # Linux platform configuration
│   ├── CMakeLists.txt
│   ├── flutter/
│   └── runner/
│
├── 📁 macos/                          # macOS platform configuration
│   ├── Flutter/
│   ├── Runner/
│   ├── Runner.xcodeproj/
│   ├── Runner.xcworkspace/
│   └── RunnerTests/
│
├── 📄 analysis_options.yaml           # Dart analysis configuration
├── 📄 analysis_results.txt            # Analysis results
├── 📄 devtools_options.yaml           # DevTools configuration
├── 📄 INTEGRATION_TEST_NOTES.md       # Integration testing notes
├── 📄 new.xml                         # Project configuration
├── 📄 newstd.iml                      # IntelliJ project file
├── 📄 PERFORMANCE_OPTIMIZATION_GUIDE.md # Performance optimization guide
├── 📄 PROFILE_PERFORMANCE_OPTIMIZATIONS.md # Profile performance optimizations
├── 📄 PROJECT_STRUCTURE.md            # Project structure documentation
├── 📄 pubspec.lock                    # Dependency lock file
├── 📄 pubspec.yaml                    # Project dependencies and metadata
├── 📄 README.md                       # This file
└── 📄 test_results_summary.md         # Test results summary
```

### Directory Descriptions

#### Core Directories

- **`lib/`** - Main application source code

  - **`core/`** - Core business logic, models, providers, services, and utilities
  - **`presentation/`** - UI layer with screens, widgets, and presentation logic

- **`test/`** - Comprehensive test suite

  - **`integration/`** - End-to-end integration tests
  - **`models/`** - Data model tests
  - **`navigation/`** - Navigation flow tests
  - **`performance/`** - Performance and 120Hz validation tests
  - **`permissions/`** - Permission handling tests
  - **`providers/`** - State management tests
  - **`screens/`** - Screen-specific tests
  - **`validation/`** - Form validation tests
  - **`widgets/`** - Widget component tests

- **`assets/`** - Application resources
  - **`animations/`** - Lottie animation files
  - **`icons/`** - Feature and subject icons
  - **`images/`** - App images and logos

#### Platform Directories

- **`android/`** - Android-specific configuration and native code
- **`ios/`** - iOS-specific configuration and native code
- **`web/`** - Web platform configuration
- **`windows/`** - Windows platform configuration
- **`linux/`** - Linux platform configuration
- **`macos/`** - macOS platform configuration

#### Build and Configuration

- **`build/`** - Generated build artifacts (auto-generated)
- **`docs/`** - Project documentation
- **Configuration files** - Various configuration files for analysis, dependencies, and project settings

## 📊 Development Status & Metrics

### Feature Completion Status

- ✅ **Profile Management**: 100% complete with full CRUD operations
- ✅ **Login System**: Redesigned with Material 3 and theme awareness
- ✅ **120Hz Optimization**: Implemented with comprehensive testing
- ✅ **Account Management**: Enhanced switching with improved UX
- ✅ **Testing Coverage**: Comprehensive test suite across all layers
- ✅ **Performance Optimization**: Memory management and smooth animations
- ✅ **Theme System**: Complete light/dark mode with smooth transitions
- ✅ **Scroll Physics**: 100% standardized across all screens with `ClampingScrollPhysics`
- ✅ **Profile Image Integration**: Complete fallback system across all profile-related screens
- ✅ **Navigation Optimization**: Immediate navigation without loading delays

### Code Quality Metrics

- **Test Coverage**: Extensive unit, widget, integration, and performance tests
- **Performance**: 120Hz refresh rate support with optimized scrolling
- **Accessibility**: Material 3 compliance with proper contrast ratios
- **Maintainability**: Clean architecture with clear separation of concerns
- **Documentation**: Comprehensive inline documentation and architectural guides

### Next Development Areas

- **Backend Integration**: Re-enable skeleton loaders when connecting to real APIs
- **API integration for real authentication and data synchronization**
- **Enhanced multimedia features with file sharing capabilities**
- **Advanced notification system with push notification support**
- **Offline-first architecture with local data synchronization**
- **Advanced analytics and performance monitoring integration**

### Technology Stack

- **Framework**: Flutter 3.10+ with Material 3 Design
- **State Management**: Riverpod (Provider pattern)
- **Local Storage**: SharedPreferences + Hive
- **Performance**: flutter_displaymode for 120Hz refresh rate
- **UI Enhancements**: flutter_animate, lottie, cached_network_image
- **File & PDF**: path_provider, open_file, pdf, printing
- **Testing**: Comprehensive Flutter Test + Integration Tests + Performance Tests

## 🧪 Comprehensive Testing Strategy

### Test Coverage Overview

The app now includes extensive test coverage across all layers:

#### Unit Tests

- **Model Tests**: Comprehensive validation of all data models
- **Provider Tests**: State management and business logic testing
- **Utility Tests**: Helper functions and performance utilities
- **Validation Tests**: Form validation and data integrity

#### Widget Tests

- **Screen Tests**: Complete UI testing for all major screens
- **Component Tests**: Individual widget behavior and rendering
- **Profile Tests**: Specialized testing for profile functionality
- **Error Handling**: Loading states and error scenarios

#### Integration Tests

- **Navigation Flow**: End-to-end user journey testing
- **Authentication Flow**: Complete login and account switching
- **Performance Integration**: 120Hz refresh rate validation
- **Profile Integration**: Complete profile management workflows

#### Performance Tests

- **Refresh Rate Validation**: 120Hz display optimization testing
- **Scroll Performance**: Multimedia and chat scrolling optimization
- **Memory Management**: Profile data loading and caching
- **Animation Performance**: Smooth transition validation

#### Specialized Test Categories

- **Permission Tests**: Notification and system permission handling
- **Form Validation**: Input validation and error messaging
- **Theme Tests**: Light/dark mode switching and consistency
- **Account Management**: Multi-account switching and data isolation

## 🚀 Application Boot Flow

### 1. Entry Point: `lib/main.dart`

**Purpose**: Application initialization and configuration
**Key Responsibilities**:

- Initialize Flutter binding
- Configure high refresh rate display
- Initialize Hive database
- Set up performance optimizations
- Configure system UI (edge-to-edge)
- Launch app with ProviderScope

**Critical Components**:

```dart
// High-performance scroll behavior for smooth scrolling
class HighPerformanceScrollBehavior extends MaterialScrollBehavior

// Main app widget with theme and routing
class StudentApp extends ConsumerWidget
```

**Performance Optimizations**:

- Image cache configuration via `PerformanceUtils.configureImageCache()`
- Display refresh rate optimization via `DisplayConfigService`
- Image pre-caching for dashboard icons
- Custom scroll physics for smooth interactions
- **Immediate Navigation**: Optimized for fast screen transitions without loading delays

### 2. Initial Routing: `lib/presentation/screens/splash/splash_screen.dart`

**Purpose**: Initialize app services and determine initial route
**Logic Flow**:

1. Run initialization in parallel: `Hive.initFlutter()`, `DisplayConfigService.configureOptimalRefreshRate()`, plus a minimum 2s splash duration
2. Read SharedPreferences for authentication state
3. Check `isLoggedIn` and `selectedAccountName`
4. Route to appropriate screen:
   - Not logged in → `/login`
   - Logged in, no account selected → `/account-selection`
   - Logged in with account → `/dashboard`

**UI**:

- Centered circular logo container with adaptive background (light matches scaffold, dark uses white for visual parity with native splash)

## 📢 Enhanced Announcement System

### Custom Icons Integration

The announcement/notice system has been enhanced with custom generated icons and improved visual design:

#### Key Features:

- **Custom Category Icons**: Replaced generic campaign icons with custom generated icons
  - `academics.png` - Academic announcements and educational content
  - `sports.png` - Sports events, competitions, and physical activities
  - `general.png` - General notices, administrative updates, and miscellaneous content
- **Enhanced Visual Design**: Larger icons (48x48 container with 4px padding) for better visibility
- **Clean Category Styling**: Underline-based category indicators matching existing card design patterns
- **Bright Color System**: Vibrant colors for better category identification
  - Academic: Indigo (#4F46E5)
  - Sports: Emerald Green (#10B981)
  - General: Purple (#8B5CF6)
  - Default: Blue (#3B82F6)

#### Technical Implementation:

- **Model Enhancement**: Added `iconAsset` field to `Announcement` model for custom icon mapping
- **Provider Integration**: Updated `DashboardProvider` with category-to-icon mapping logic
- **Widget Optimization**: Enhanced `AnnouncementCard` with improved layout and styling
- **Performance Optimized**: Efficient icon loading and caching for smooth scrolling

#### Visual Design:

- **Consistent Styling**: Matches existing card design patterns across the app
- **Improved Hierarchy**: Better visual separation between content and categories
- **Enhanced Readability**: Bright colors ensure category visibility in both light and dark themes
- **Clean Layout**: Removed bulky capsule designs in favor of elegant underline styling

## 🎨 Enhanced Authentication System

### Login Screen Redesign

The login screen has been completely redesigned with Material 3 principles and theme-aware styling:

#### Key Features:

- **Theme-Aware Design**: Automatic adaptation between light and dark modes
- **Modern Material 3 Styling**: Clean, contemporary interface design
- **Smooth Animations**: Enhanced user experience with fluid transitions
- **Performance Optimized**: Efficient rendering and state management
- **Responsive Layout**: Adapts to different screen sizes and orientations

#### Theme Implementation:

- **Light Mode**: Cream/beige background with green accent colors
- **Dark Mode**: Dark gradient background with bright green highlights
- **Color Scheme**:
  - Light: `#C7D53F` and `#97C344` for text elements
  - Dark: `#D6EB0C` and `#90D40D` for enhanced visibility
- **Typography**: Consistent with app-wide Quicksand font family

#### Technical Implementation:

- Advanced animation controllers for smooth transitions
- Theme-aware color management with automatic contrast adjustment
- Optimized state management with minimal rebuilds
- Proper system UI integration with edge-to-edge design

## 🎨 Core Layer - Foundation Components

### Theme System: `lib/core/theme/app_theme.dart`

**Purpose**: Centralized theming with Material 3 design system

**🎨 Code Structure & Customization Points**:

```dart
class AppTheme {
  // 🎯 PRIMARY COLORS - Change these to modify app's main colors
  static const Color primaryColor = Color(0xFF3B82F6);     // Main blue
  static const Color secondaryColor = Color(0xFF10B981);   // Green accent
  static const Color errorColor = Color(0xFFEF4444);       // Red for errors
  static const Color warningColor = Color(0xFFF59E0B);     // Orange warnings
  static const Color successColor = Color(0xFF10B981);     // Green success

  // 🌅 LIGHT THEME COLORS - Modify for light mode appearance
  static const Color lightBackground = Color(0xFFF8FAFC);  // Main background
  static const Color lightSurface = Color(0xFFFFFFFF);     // Card/surface color
  static const Color lightOnSurface = Color(0xFF1E293B);   // Text on surfaces

  // 🌙 DARK THEME COLORS - Modify for dark mode appearance
  static const Color darkBackground = Color(0xFF121212);   // Dark background
  static const Color darkSurface = Color(0xFF1E1E1E);      // Dark surfaces
  static const Color darkOnSurface = Color(0xFFE0E0E0);    // Light text
}
```

**🔧 Key Customization Areas**:

- **Colors**: Change `primaryColor`, `secondaryColor` for brand colors
- **Typography**: Modify `_textTheme()` method for font sizes and weights
- **Button Styles**: Edit `_elevatedButtonTheme` and `_outlinedButtonTheme`
- **Card Appearance**: Customize `_cardTheme()` for card styling
- **App Bar**: Modify `_appBarTheme()` for header appearance

**Features**:

- Light and dark theme variants
- Google Fonts integration (Quicksand)
- Custom component themes (buttons, cards, app bars)
- Material 3 design system compliance
- Consistent color scheme across the app

**Usage**: Applied globally in `StudentApp` and referenced by all UI components

### State Management Providers

#### 1. Theme Provider: `lib/core/providers/theme_provider.dart`

**Purpose**: Global theme state management with persistence
**Features**:

- Riverpod StateNotifier for theme mode
- SharedPreferences persistence
- System theme detection
- Automatic UI updates on theme changes

#### 2. Authentication Provider: `lib/core/providers/auth_provider.dart`

**Purpose**: Mock authentication state management
**Features**:

- Simulated sign-in/sign-out flows
- Token and user data persistence
- Authentication state tracking
- Future-ready for real authentication integration

#### 3. Dashboard Provider: `lib/core/providers/dashboard_provider.dart`

**Purpose**: Dashboard data management
**Components**:

- `announcementsProvider`: Carousel announcements data
- `liveUpdateItemsProvider`: Dashboard grid items with notifications and status tags
- Integration with PaidTag widget for fee status display
- Mock data for testing and development

#### 4. Homework Provider: `lib/core/providers/homework_provider.dart`

**Purpose**: Homework state management and filtering
**Features**:

- Homework data storage
- Subject-based filtering
- State persistence
- Real-time updates

#### 5. Multimedia Provider: `lib/core/providers/multimedia_provider.dart`

**Purpose**: Chat and multimedia data management
**Features**:

- Chat list management
- Message state handling
- Group chat categorization
- Unread message tracking

#### 6. Chat Detail Provider: `lib/core/providers/chat_detail_provider.dart`

**Purpose**: Individual chat conversation data
**Features**:

- Message history management
- Message types (text, document, video, link)
- Sender information
- Timestamp tracking

#### 7. Media Viewer Provider: `lib/core/providers/media_viewer_provider.dart`

**Purpose**: Media file organization and categorization
**Features**:

- Media item categorization (Documents, Videos, Links)
- File metadata management
- Thumbnail handling
- Search functionality

#### 8. Account Switching Provider: `lib/core/providers/account_switching_provider.dart`

**Purpose**: Account switching state management
**Features**:

- Multi-account switching functionality
- Account state persistence
- Smooth account transitions
- Account validation and error handling

#### 9. Notification Settings Provider: `lib/core/providers/notification_settings_provider.dart`

**Purpose**: Notification preferences management
**Features**:

- Notification toggle state management
- Settings persistence with SharedPreferences
- Real-time settings updates
- Permission handling integration

#### 10. Privacy Settings Provider: `lib/core/providers/privacy_settings_provider.dart`

**Purpose**: Privacy and security settings management
**Features**:

- Privacy preference management
- Security settings state
- Data usage controls
- Settings validation and persistence

#### 11. Profile Provider: `lib/core/providers/profile_provider.dart`

**Purpose**: Profile data management
**Features**:

- User profile information management
- Profile editing and validation
- Profile data persistence
- Error handling and loading states

#### 12. Profile Providers: `lib/core/providers/profile_providers.dart`

**Purpose**: Additional profile-related providers
**Features**:

- Extended profile functionality
- Specialized profile data handling
- Profile-specific state management
- Integration with other profile components

#### 13. Optimized Theme Provider: `lib/core/providers/optimized_theme_provider.dart`

**Purpose**: Performance-optimized theme provider
**Features**:

- Enhanced theme switching performance
- Optimized state management
- Reduced rebuild frequency
- Memory-efficient theme handling

## ⚡ Performance Optimization System

### Enhanced Performance Features

The app includes comprehensive performance optimizations:

#### Display Optimization

- **120Hz Refresh Rate Support**: Automatic detection and configuration
- **High-Performance Scroll Physics**: Optimized scrolling with `BouncingScrollPhysics`
- **Edge-to-Edge System UI**: Modern full-screen experience
- **Optimized Image Caching**: Strategic pre-caching for dashboard icons

#### Memory Management

- **Optimized SharedPreferences**: Batched operations and caching (`optimized_preferences.dart`)
- **Performance Monitoring**: Real-time performance tracking (`performance_monitor.dart`)
- **Profile Performance Monitoring**: Specialized profile screen optimization (`profile_performance_monitor.dart`)
- **Strategic RepaintBoundary**: Reduced unnecessary widget rebuilds

#### Animation Optimization

- **Smooth Theme Transitions**: Optimized theme switching with minimal rebuilds
- **Efficient Animation Controllers**: Proper lifecycle management and disposal
- **Loading State Optimization**: Skeleton screens and progressive loading
- **Gesture Response**: Immediate visual feedback for user interactions

### Data Models

#### 1. Account Info: `lib/core/models/account_info.dart`

**Purpose**: Student account data structure
**Properties**:

- Account name, class, avatar URL
- Immutable design with copyWith support
- JSON serialization/deserialization
- Mock data helper for development

#### 2. Dashboard Models: `lib/core/models/dashboard_models.dart`

**Purpose**: Dashboard-specific data structures

**🎨 Code Structure & Customization Points**:

```dart
// 📢 ANNOUNCEMENT MODEL - Modify announcement data structure
class Announcement {
  final String id;          // Unique identifier
  final String category;    // Category (e.g., "Academics", "Sports")
  final String title;       // Announcement title
  final String date;        // Display date format
  final String content;     // Full announcement content

  // Add new fields here for additional announcement data
  // final String? imageUrl;     // Optional announcement image
  // final Priority priority;    // Announcement priority level
  // final bool isUrgent;        // Urgent announcement flag
}

// 📊 LIVE UPDATE ITEM MODEL - Modify dashboard grid items
class LiveUpdateItem {
  final String title;              // Display title (e.g., "Homework", "Fees")
  final String iconAsset;          // Icon path in assets folder
  final int? notificationCount;    // Red badge number (null = no badge)
  final Widget? statusTag;         // Custom status widget (e.g., PaidTag)

  // Add new fields for enhanced functionality
  // final Color? backgroundColor;   // Custom background color
  // final String? subtitle;         // Additional description
  // final bool isEnabled;           // Enable/disable item
  // final VoidCallback? onTap;      // Custom tap handler
}
```

**🔧 Key Customization Areas**:

- **Announcement Fields**: Add `imageUrl`, `priority`, `isUrgent` for enhanced announcements
- **Live Update Properties**: Add `backgroundColor`, `subtitle`, `isEnabled` for more control
- **Data Validation**: Add validation methods for required fields
- **Serialization**: Add `toJson()`/`fromJson()` methods for API integration
- **Mock Data**: Modify default values in providers for testing

**Components**:

- `Announcement`: Carousel announcement data with category and content
- `LiveUpdateItem`: Dashboard grid item with notifications and status tags
- Status tags and notification counts for visual indicators

#### 3. Chat Models: `lib/core/models/chat_model.dart`

**Purpose**: Chat list item data structure
**Properties**:

- Group name, last message, sender
- Unread count, avatar URL
- Chat type classification (class, subject, school)
- Timestamp information

#### 4. Message Models: `lib/core/models/message_model.dart`

**Purpose**: Individual message data structure with enhanced date support
**Features**:

- Message content and metadata
- Message types (text, document, video, link)
- Sender identification
- File attachments support
- **Date field support** for chat organization
- **Timestamp information** for message ordering
- **Message ID** for selection and management

**Enhanced Properties**:

- **Date Field**: Added `date` property for date separator integration
- **Smart Date Formatting**: Supports "Today", "Yesterday", and specific dates
- **Selection Support**: Unique message ID for WhatsApp-style selection
- **Type Classification**: Comprehensive message type support for different content

#### 5. Media Item Models: `lib/core/models/media_item_model.dart`

**Purpose**: Media file metadata structure
**Properties**:

- File type, name, sender
- Thumbnail URLs, icons, colors
- Date information
- URL links for external content

#### 6. Profile Models: `lib/core/models/profile_models.dart`

**Purpose**: Profile-specific data structures
**Components**:

- User profile information models
- Settings and preferences data structures
- Profile validation and error handling
- Comprehensive profile data management

#### 7. Profile Models Example: `lib/core/models/profile_models_example.dart`

**Purpose**: Profile model examples and templates
**Features**:

- Example implementations of profile models
- Template structures for profile data
- Development and testing helpers
- Best practice examples

### Services Layer

#### 1. Display Configuration Service: `lib/core/services/display_config_service.dart`

**Purpose**: High refresh rate optimization
**Features**:

- 120Hz display mode detection and activation
- Supported refresh rate enumeration
- Optimal mode selection
- Diagnostic information
- Error handling and fallbacks

#### 2. Display Configuration Service Simple: `lib/core/services/display_config_service_simple.dart`

**Purpose**: Alternative simplified refresh rate configuration
**Usage**: Backup implementation for devices with limited support

#### 3. File Download Service: `lib/core/services/file_download_service.dart`

**Purpose**: File download and management functionality
**Features**:

- File download handling
- Progress tracking
- Storage management
- Error handling and retry logic

#### 4. Account Management Service: `lib/core/services/account_management_service.dart`

**Purpose**: Account switching and management functionality
**Features**:

- Multi-account management
- Account switching logic
- Account validation and verification
- Secure account data handling

### Utility Classes

#### 1. System UI Helper: `lib/core/utils/system_ui_helper.dart`

**Purpose**: System navigation bar management
**Features**:

- Decoupled system UI configuration
- Automatic brightness calculation for navigation icons
- Theme-aware color management with luminance detection
- Edge-to-edge status bar support
- Cross-platform compatibility

#### 2. Performance Utils: `lib/core/utils/performance_utils.dart`

**Purpose**: Performance optimization utilities
**Features**:

- Image cache configuration
- Optimized CachedNetworkImage wrapper
- ListView performance settings
- Performance monitoring and logging

#### 3. Subject Helper: `lib/core/utils/subject_helper.dart`

**Purpose**: Subject-specific styling and data management
**Features**:

- Subject color mapping
- Icon asset management
- Consistent subject styling
- Extensible subject definitions

#### 4. Account Switching Helper: `lib/core/utils/account_switching_helper.dart`

**Purpose**: Account switching utilities
**Features**:

- Account switching logic
- Account validation utilities
- Switching animation helpers
- Account state management utilities

#### 5. Optimized Preferences: `lib/core/utils/optimized_preferences.dart`

**Purpose**: Performance-optimized SharedPreferences
**Features**:

- Batched preference writes
- Preference caching for performance
- Optimized read/write operations
- Memory-efficient preference handling

#### 6. Performance Monitor: `lib/core/utils/performance_monitor.dart`

**Purpose**: Performance monitoring utilities
**Features**:

- Performance metrics collection
- Memory usage monitoring
- Frame rate tracking
- Performance bottleneck detection

#### 7. Profile Performance Monitor: `lib/core/utils/profile_performance_monitor.dart`

**Purpose**: Profile-specific performance monitoring
**Features**:

- Profile screen performance tracking
- Profile data loading optimization
- Profile-specific metrics collection
- Profile performance analytics

### Routing System: `lib/core/router/app_router.dart`

**Purpose**: Centralized navigation management
**Features**:

- Route name constants
- Animated route transitions
- Route parameter handling
- Deep linking support

**Route Structure**:

```
/ → SplashScreen
/login → LoginScreen (Redesigned with Material 3 theme-aware styling)
/account-selection → AccountSelectionScreen
/success → SuccessScreen
/dashboard → DashboardScreen
/explore → ExploreScreen
/multimedia → MultimediaScreen
/payment-success → PaymentSuccessScreen
/payment-page → PaymentPage
/support → SupportScreen
/create-ticket → CreateTicketScreen
/ticket-detail → TicketDetailScreen
/notice-board → NoticeBoardScreen
/notice-detail → NoticeDetailScreen
/calendar → CalendarScreen
/timetable → TimetableScreen
/attendance → AttendanceScreen
/fees → FeesScreen
/academics → ExamsResultsScreen
/homework → HomeworkTodoScreen
/personal-details → PersonalDetailsScreen (NEW)
/notification-settings → NotificationSettingsScreen (NEW)
/privacy-security → PrivacySecurityScreen (NEW)
/about-digischool → AboutDigischoolScreen (NEW)
/user-account → UserAccountScreen (NEW)
```

## 🔐 Profile Management System

### Complete Profile Functionality

The app now includes a comprehensive profile management system with full CRUD operations and settings management:

#### Profile Screens (`lib/presentation/screens/profile/`)

**1. Personal Details Screen** (`personal_details_screen.dart`)

- **Purpose**: Student information management and editing
- **Features**:
  - View and edit personal information (name, class, roll number)
  - Contact details management (phone, email, address)
  - Parent/guardian information
  - Form validation with real-time feedback
  - Data persistence with SharedPreferences
  - Loading states and error handling

**2. Notification Settings Screen** (`notification_settings_screen.dart`)

- **Purpose**: Notification preferences management
- **Features**:
  - Toggle notifications for different categories (homework, fees, announcements)
  - Push notification controls
  - Email notification preferences
  - Settings persistence and immediate updates
  - Permission handling integration
  - **Clean UX**: Removed popup feedback (SnackBar) for notification toggles to provide cleaner user experience
  - **Academic Alerts**: Updated notification setting from "Result Alerts" to "Academic Alerts" for consistency

**3. Privacy & Security Screen** (`privacy_security_screen.dart`)

- **Purpose**: Privacy controls and security settings
- **Features**:
  - Data privacy preferences
  - Account security settings
  - Password change functionality
  - Data sharing controls
  - Privacy policy and terms access

**4. About DigiSchool Screen** (`about_digischool_screen.dart`)

- **Purpose**: App information and support
- **Features**:
  - App version and build information
  - Feature overview and help
  - Terms of service and privacy policy links
  - Developer information and credits
  - Support contact information

**5. User Account Screen** (`user_account_screen.dart`)

- **Purpose**: Main account management hub
- **Features**:
  - Account overview and quick actions
  - Profile picture management
  - Account switching integration
  - Settings shortcuts
  - Logout functionality

#### Profile Providers (`lib/core/providers/`)

**Enhanced Profile State Management**:

- `profile_provider.dart`: Core profile data management
- `notification_settings_provider.dart`: Notification preferences with persistence
- `privacy_settings_provider.dart`: Privacy and security settings management
- `profile_providers.dart`: Additional profile-related state management

#### Profile Models (`lib/core/models/`)

**Comprehensive Data Structures**:

- `profile_models.dart`: Complete profile data models with validation
- `profile_models_example.dart`: Example implementations and templates

#### Personal Details Screen (`lib/presentation/screens/profile/personal_details_screen.dart`)

**Purpose**: Display student personal information in read-only format
**Features**:

- **Read-Only Design**: Clean interface showing information managed by school
- **Typography Improvements**: Enhanced font sizes (18px titles, 16px values, 14px notice text)
- **Color Contrast**: Improved contrast ratios for better accessibility
- **Card-Based Layout**: Organized information in clean, modern cards
- **School Management Notice**: Clear indication that details are managed by school administration

#### Profile Widgets (`lib/presentation/widgets/profile/`)

**Specialized Profile Components**:

- `profile_loading_widgets.dart`: Loading states and skeleton screens
- `profile_error_widgets.dart`: Error handling and retry mechanisms

#### New Shared Widgets (`lib/presentation/widgets/`)

**Enhanced UI Components**:

- `appearance_bottom_sheet.dart`: Theme selection bottom sheet with smooth transitions
  - Light/dark mode toggle
  - System theme option
  - Immediate theme switching
  - Material 3 design compliancecreen
    /homework-subjects → HomeworkSubjectsScreen

````

## 🎭 Presentation Layer - User Interface

### Authentication & Onboarding Screens

#### 1. Splash Screen: `lib/presentation/screens/splash/splash_screen.dart`

**Purpose**: Initial app state determination
**Features**:

- Logo animation display
- Authentication state checking
- Automatic routing logic
- Loading state management

#### 2. Login Screen: `lib/presentation/screens/auth/login_screen.dart`

**Purpose**: User authentication interface
**Features**:

- Google Sign-In integration (simulated)
- Branded login UI
- Success state management
- Navigation to account selection

**UI Updates**:
- Replaced image-based login button with a native, high-quality coded button
- Preserved existing colors, shape, and motion; added Google "G" logo icon
- Press animation (scale), shimmer entrance, and loading spinner on sign-in
- **Google Logo Integration**: Updated with proper Google "G" logo asset (`assets/images/G.png`)

#### 3. Account Selection Screen: `lib/presentation/screens/auth/account_selection_screen.dart`

**Purpose**: Multi-account management interface with optimized avatar system
**Features**:

- **Avatar System**: Real user profile images instead of placeholder icons
  - Gender-based avatar selection (male.png/female.png)
  - Proper asset loading with error handling
  - Consistent avatar sizing and positioning
- **Student Account Listing**:
  - Pratibha (Class X B) → female.png avatar
  - Aman Khanna (Class X B) → male.png avatar
  - Aryan Khanna (Class VI B) → male.png avatar
- **Performance Optimizations**:
  - Const constructors for better widget rebuild performance
  - Optimized animations with reduced delays (100-500ms)
  - Efficient state management and UI updates
- **Selection Highlight**: Theme-aware colors and borders with smooth transitions
- **Legal Integration**: Tappable Terms of Service and Privacy Policy links
- **Data Persistence**: Background saving of account data without UI blocking
- **Navigation**: Smooth transition to success screen after account selection

#### 4. Success Screen: `lib/presentation/screens/auth/success_screen.dart`

**Purpose**: Post-login confirmation with animation and auto-redirect
**Features**:

- Lottie success animation (`assets/animations/success_animation.json`)
- Auto-navigation to `/dashboard` after animation completes (fade transition)
- Clears `showConfetti` flag in SharedPreferences before navigating

#### 5. Account Switched Screen: `lib/presentation/screens/auth/account_switched_screen.dart`

**Purpose**: Account switching confirmation
**Features**:

- Switch confirmation UI
- Account information display
- Navigation back to dashboard

### Dashboard & Navigation

#### 1. Dashboard Screen: `lib/presentation/screens/dashboard/dashboard_screen.dart`

**Purpose**: Main application shell with tab navigation and premium animated navigation bar
**Features**:

- **Animated Navigation Bar**: Custom animated bottom navigation with premium feel
  - Elastic bounce animation on icon tap (scale to 1.2x)
  - Smooth fade transitions between states
  - Blue indicator background for selected items (Colors.blue with 15% opacity)
  - Optimized for performance on older devices
  - Ready for Lottie animation upgrade (commented integration points)
- **Navigation Structure**:
  - Home tab: Dashboard with announcements and live updates
  - Explore tab: Feature discovery and navigation
  - Profile tab: User settings and account management
- PageView with smooth page transitions
- Account switching functionality
- Student data management
- Consistent placeholder avatars across Home/Profile/User Account when no image is provided

**Animation Details**:
- **Icon Scale**: 1.0 → 1.2 with `Curves.elasticOut` for bouncy feel
- **Transition Duration**: 300ms for smooth, responsive animations
- **Indicator Animation**: 200ms fade with `Curves.easeInOut`
- **Icon Size**: 26px (optimized for 65px navigation bar height)
- **Label Size**: 11px with bold weight when selected

**Future Lottie Integration**:
To upgrade to Lottie animations, simply:
1. Add JSON files to `assets/animations/` (nav_home.json, nav_explore.json, nav_profile.json)
2. Uncomment the `lottieAsset` parameters in dashboard_screen.dart
3. Animations will automatically replace icon transitions

#### 2. Home Screen: `lib/presentation/screens/dashboard/home_screen.dart`

**Purpose**: Dashboard home tab with live updates and optimized interface
**Features**:
- **Scroll Physics**: Implemented `ClampingScrollPhysics` to prevent infinite scrolling
- **Profile Image Integration**:
  - Real user avatars using AvatarUtils system
  - Gender-based avatar selection (male.png/female.png)
  - Proper fallback handling with placeholder avatars
- **Account Switching**: Enhanced account management with profile image support
- **Interface Cleanup**:
  - Removed debug "Direct Asset Test" section
  - Clean, professional appearance
  - Production-ready interface
- **Notification Badge**: Clean dot indicator instead of number badges for better UX
- **Calendar Integration**: Quick access to calendar functionality
- **Typography Improvements**: Enhanced font sizes and contrast for better readability
- **Performance**: Optimized with const constructors and efficient widget management

**🎨 Code Structure & Customization Points**:

```dart
// 📱 MAIN LAYOUT STRUCTURE
Column(
  children: [
    // 🎠 ANNOUNCEMENT CAROUSEL - Modify carousel appearance
    Container(
      height: 180,                    // Carousel height (change for size)
      child: PageView.builder(
        controller: _announcementController,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),  // Card spacing
            child: AnnouncementCard(...),
          );
        },
      ),
    ),

    // 🔴 CAROUSEL INDICATORS - Customize dot indicators
    Row(
      children: List.generate(announcements.length, (index) {
        return AnimatedContainer(
          width: isActive ? 24 : 8,     // Active/inactive dot width
          height: 8,                    // Dot height
          margin: EdgeInsets.symmetric(horizontal: 4),  // Dot spacing
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),        // Dot roundness
            color: isActive ? Colors.black87 : Colors.grey, // Dot colors
          ),
        );
      }),
    ),

    // 📊 LIVE UPDATES GRID - Modify grid layout
    GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,        // Number of columns (change for layout)
        crossAxisSpacing: 20,     // Horizontal spacing between items
        mainAxisSpacing: 36,      // Vertical spacing between items
        childAspectRatio: 0.95,   // Item width/height ratio
      ),
      itemBuilder: (context, index) => LiveUpdateGridItem(...),
    ),
  ],
)
````

**🔧 Key Customization Areas**:

- **Carousel Height**: Change `height: 180` for carousel size
- **Grid Layout**: Modify `crossAxisCount`, spacing, and `childAspectRatio`
- **Padding**: Adjust `EdgeInsets` values throughout for spacing
- **Indicator Dots**: Customize size, colors, and spacing
- **Auto-rotation**: Modify `_carouselTimer` duration
- **Greeting Messages**: Edit time-based greeting logic

**Features**:

- Announcement carousel with auto-rotation
- Live updates grid with notifications
- Student greeting with time-based messages
- Account management sheet integration
- Feature navigation tiles
- Placeholder avatar displayed when no profile image is available

**Key Components**:

- Announcement carousel with PageView
- Live updates grid with notification badges
- Student avatar and greeting
- Account switching functionality
- Feature navigation to all app sections

#### 3. Profile Screen: `lib/presentation/screens/dashboard/profile_screen.dart`

**Purpose**: User profile and settings management
**Features**:

- Theme toggle functionality
- Account management
- Logout functionality
- Profile information display
- **Scroll Physics**: Implemented `ClampingScrollPhysics` to prevent infinite scrolling
- **Profile Image Integration**: Updated avatar display with proper fallback handling
- **Account Switching**: Enhanced account management with profile image support
- Placeholder avatar when no profile image is available

#### 4. Explore Screen: `lib/presentation/screens/explore/explore_screen.dart`

**Purpose**: Feature discovery and navigation hub
**Features**:

- Categorized feature grid
- Search functionality
- Animated route transitions
- Skeleton loading states
- **Scroll Physics**: Implemented `ClampingScrollPhysics` to prevent infinite scrolling

### Academic Features

#### 1. Homework Todo Screen: `lib/presentation/screens/homework/homework_todo_screen.dart`

**Purpose**: Homework management and tracking
**Features**:

- Homework list display
- Subject-based filtering
- Due date tracking
- Completion status management

#### 2. Timetable Screen: `lib/presentation/screens/timetable/timetable_screen.dart`

**Purpose**: Class schedule display
**Features**:

- Weekly timetable grid
- Period information display
- Subject color coding
- Time slot management

#### 3. Attendance Screen: `lib/presentation/screens/attendance/attendance_screen.dart`

**Purpose**: Attendance tracking and reporting
**Features**:

- Attendance calendar view
- Attendance statistics
- Marking functionality
- Report generation

#### 4. Calendar Screen: `lib/presentation/screens/calendar/calendar_screen.dart`

**Purpose**: Academic calendar and events
**Features**:

- Monthly calendar view
- Event display
- Academic year management
- Important dates highlighting

### Financial & Administrative

#### 1. Fees Screen: `lib/presentation/widgets/fees_card.dart`

**Purpose**: Fee management and payment status tracking
**Features**:

- **Payment Status Management**: Three-tier status system (Unpaid → Pending → Paid)
- **Dynamic Status Updates**: Real-time status changes after payment submission
- **Transaction Tracking**: Unique transaction IDs and payment dates
- **Status-Based Navigation**: Different actions for unpaid, pending, and paid fees
- **Success Feedback**: User notifications for payment submissions

**Payment Status Flow**:

- **Unpaid** (Red): User can initiate payment
- **Pending** (Amber): Payment proof submitted, awaiting school verification
- **Paid** (Green): Payment verified and approved by school

#### 2. Payment Page: `lib/presentation/screens/fees/payment_page.dart`

**Purpose**: Modern QR code-based payment interface
**Features**:

- **QR Code Generation**: Dynamic UPI QR codes for instant payment
- **UPI Deep Linking**: Direct integration with UPI apps (Google Pay, PhonePe, Paytm)
- **Payment Proof Upload**: Screenshot upload for payment verification
- **Modern UI Design**: Card-based layout with dark/light theme support
- **Streamlined Flow**: Single "Pay Now" button with clear instructions
- **Status Integration**: Automatic status update to "Pending" after submission

**Technical Features**:

- QR code generation using `qr_flutter`
- UPI deep linking with `url_launcher`
- Image picker integration for payment proof
- Theme-aware design with proper color schemes
- Android security compliance (no file URI exposure)

#### 3. Payment Success Screen: `lib/presentation/screens/fees/payment_success_screen.dart`

**Purpose**: Payment confirmation and status display
**Features**:

- **Status-Aware Display**: Different UI for pending vs paid payments
- **Transaction Details**: Complete payment information with proper formatting
- **PDF Receipt Generation**: In-memory PDF generation and temporary storage
- **Receipt Viewing**: Automatic opening via default PDF viewer
- **Theme Integration**: Dark/light theme support with proper styling

**Status-Specific Features**:

- **Pending Payments**: Hourglass icon, "Payment Submitted" message
- **Paid Payments**: Checkmark icon, "Payment Successful" message
- **Dynamic Content**: Status-appropriate text and styling

### Communication & Support

#### 1. Multimedia Screen: `lib/presentation/screens/multimedia/multimedia_screen.dart`

**Purpose**: Chat and communication hub
**Features**:

- Chat list with categories
- Search functionality
- Unread message indicators
- Chat type filtering (All, Class, School, Unread)
- Real-time chat updates

**Key Functionality**:

- Chat categorization and filtering
- Search across chat names and messages
- Unread message tracking
- Navigation to chat details

#### 2. Chat Detail Screen: `lib/presentation/screens/multimedia/chat_detail_screen.dart`

**Purpose**: Individual chat conversation interface with WhatsApp-style functionality
**Features**:

- Message history display with date separators
- WhatsApp-style message selection (long-press to select)
- Multi-message selection support (up to 2 messages for copy)
- Dynamic AppBar with selection count and copy options
- Custom floating toast notifications
- Message search functionality
- Scroll-to-bottom button
- Message highlighting for search results
- Performance optimizations with RepaintBoundary

**Advanced Features**:

- **Date Separators**: "Today", "Yesterday", and specific date displays
- **Message Selection**: Long-press (300ms) to select messages with visual feedback
- **Multi-Selection**: Tap additional messages to select multiple (with 2-message copy limit)
- **Copy Functionality**: Copy selected messages to clipboard with automatic deselection
- **AppBar Integration**: Dynamic title showing selection count and conditional menu options
- **Custom Toast**: Floating overlay-based notifications replacing standard SnackBar
- **Search within messages** with highlighting
- **Scroll position management**
- **Message caching for performance**
- **Real-time message updates**

#### 3. Media Viewer Screen: `lib/presentation/screens/multimedia/media_viewer_screen.dart`

**Purpose**: Media file organization and viewing
**Features**:

- Tabbed media organization (All, Documents, Videos, Links)
- Media search functionality
- File type categorization
- Thumbnail display
- File metadata viewing

#### 4. Support Screen: `lib/presentation/screens/support/support_screen.dart`

**Purpose**: Support ticket management
**Features**:

- Ticket listing
- Ticket status tracking
- Create ticket navigation
- Ticket filtering

#### 5. Create Ticket Screen: `lib/presentation/screens/support/create_ticket_screen.dart`

**Purpose**: New support ticket creation
**Features**:

- Ticket form interface
- Category selection
- Priority setting
- File attachment support

#### 6. Ticket Detail Screen: `lib/presentation/screens/support/ticket_detail_screen.dart`

**Purpose**: Individual ticket details and updates
**Features**:

- Ticket information display
- Update history
- Response functionality
- Status tracking

### Notifications & Information

#### 1. Notice Board Screen: `lib/presentation/screens/notices/notice_board_screen.dart`

**Purpose**: School announcements and notices
**Features**:

- Notice listing
- Category filtering
- Search functionality
- Notice detail navigation

#### 2. Notice Detail Screen: `lib/presentation/screens/notices/notice_detail_screen.dart`

**Purpose**: Individual notice details
**Features**:

- Full notice content display
- Metadata information
- Related notices
- Sharing functionality

#### 3. Notification Screen: `lib/presentation/screens/notifications/notification_screen.dart`

**Purpose**: System notifications management
**Features**:

- Notification listing
- Read/unread status
- Notification categories
- Action handling

### User Management

#### 1. User Account Screen: `lib/presentation/screens/profile/user_account_screen.dart`

**Purpose**: User account management
**Features**:

- Profile information display
- Account settings
- Privacy controls
- Data management
- Placeholder avatar when no profile image is available

## 🧩 UI Components and Widgets

### Core UI Components

#### 1. Animated Button: `lib/presentation/widgets/animated_button.dart`

**Purpose**: Reusable animated button component

**🎨 Code Structure & Customization Points**:

```dart
// 📏 BUTTON DIMENSIONS - Change size here
Container(
  width: double.infinity,    // Full width (change to specific value)
  height: 56,               // Button height (modify for different sizes)

  // 🎨 BUTTON STYLING - Customize appearance
  decoration: BoxDecoration(
    gradient: LinearGradient(  // Gradient colors
      colors: [
        Theme.of(context).colorScheme.primary,    // Start color
        Theme.of(context).colorScheme.secondary,  // End color
      ],
    ),
    borderRadius: BorderRadius.circular(16),      // Corner radius
    boxShadow: [                                  // Shadow effect
      BoxShadow(
        color: primary.withValues(alpha: 0.3),    // Shadow color
        blurRadius: 20,                           // Shadow blur
        offset: const Offset(0, 8),               // Shadow position
      ),
    ],
  ),

  // 🎭 ANIMATION SETTINGS - Modify animation behavior
  transform: Matrix4.identity()
    ..scale(_isPressed ? 0.95 : 1.0),            // Press scale effect
)
```

**🔧 Key Customization Areas**:

- **Size**: Change `width` and `height` properties
- **Colors**: Modify gradient colors or use solid color
- **Border Radius**: Adjust `BorderRadius.circular()` value
- **Shadow**: Customize `BoxShadow` properties
- **Animation**: Change scale values and duration
- **Loading State**: Modify `CircularProgressIndicator` appearance

**Features**:

- Gradient background with theme colors
- Press/hover animations with scale effect
- Loading states with progress indicator
- Customizable styling and dimensions

#### 2. Announcement Card: `lib/presentation/widgets/announcement_card.dart`

**Purpose**: Dashboard announcement display
**Features**:

- Gradient background design
- Category badges
- Date and time display
- Content preview

#### 3. Flip Announcement Card: `lib/presentation/widgets/flip_announcement_card.dart`

**Purpose**: Animated announcement card with flip effect
**Features**:

- 3D flip animation
- Front/back content display
- Interactive animations
- Performance optimized

#### 4. Live Update Grid Item: `lib/presentation/widgets/live_update_grid_item.dart`

**Purpose**: Dashboard feature tiles

**🎨 Code Structure & Customization Points**:

```dart
// 🎨 CARD STYLING - Modify card appearance
Material(
  color: theme.colorScheme.surface,           // Card background color
  borderRadius: BorderRadius.circular(28.0),  // Card corner radius
  elevation: 4.0,                             // Card shadow depth

  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28.0),
      border: Border.all(
        color: Colors.grey.shade200,    // Border color
        width: 1.0,                     // Border thickness
      ),
    ),

    // 📏 CARD DIMENSIONS - Modify internal spacing
    child: Padding(
      padding: const EdgeInsets.all(20.0),  // Internal padding

      child: Column(
        children: [
          // 🎯 ICON CONTAINER - Customize icon appearance
          Container(
            padding: const EdgeInsets.all(12),        // Icon padding
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1), // Icon background
              borderRadius: BorderRadius.circular(20),   // Icon container radius
            ),
            child: Image.asset(
              iconAsset!,
              width: 44,      // Icon width
              height: 44,     // Icon height
            ),
          ),

          // 🔴 NOTIFICATION BADGE - Customize notification indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? const Color(0xFF0EA5E9)
                  : const Color(0xFFE0F2FE),        // Badge background color
              borderRadius: BorderRadius.circular(14), // Badge roundness
            ),
            child: Text(
              notificationCount.toString(),
              style: TextStyle(
                color: isDarkMode
                    ? Colors.white
                    : const Color(0xFF0369A1),      // Badge text color
                fontSize: 11,                       // Badge text size
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  ),
)

// 🎨 COLOR CUSTOMIZATION - Modify accent colors per feature
Color _getAccentColor(String title, bool isDark) {
  switch (title) {
    case 'Homework': return Color(0xFF8B5CF6);    // Purple
    case 'Fees': return Color(0xFF10B981);        // Green
    case 'Multimedia': return Color(0xFFFC6331);  // Orange
    // Add more colors for different features
  }
}
```

**🔧 Key Customization Areas**:

- **Card Shape**: Change `borderRadius` values for different roundness
- **Card Size**: Modify `padding` values for internal spacing
- **Icon Size**: Adjust `width` and `height` of icon
- **Colors**: Edit `_getAccentColor()` method for feature-specific colors
- **Badge Style**: Customize notification badge appearance
- **Shadow**: Modify `elevation` for card depth
- **Border**: Change border color and thickness

**Features**:

- Icon display with feature-specific accent colors
- Notification badges with count display
- Status tags (Paid, Pending, etc.)
- Navigation functionality with tap effects
- Theme-aware styling for light/dark modes

#### 5. Live Update Item: `lib/presentation/widgets/live_update_item.dart`

**Purpose**: Individual live update component
**Features**:

- Update content display
- Timestamp information
- Category indicators
- Interactive elements

#### 6. Manage Accounts Sheet: `lib/presentation/widgets/manage_accounts_sheet.dart`

**Purpose**: Account switching bottom sheet
**Features**:

- Account list display
- Selection functionality
- Avatar and class information
- Smooth animations

#### 7. Account Card: `lib/presentation/widgets/account_card.dart`

**Purpose**: Individual account selection card
**Features**:

- Account information display
- Avatar and class details
- Selection state management
- Tap handling

#### 8. Student Menu Item: `lib/presentation/widgets/student_menu_item.dart`

**Purpose**: Student menu option component
**Features**:

- Menu item styling
- Icon and text display
- Navigation functionality
- Consistent design

#### 9. Profile Menu Item: `lib/presentation/widgets/profile_menu_item.dart`

**Purpose**: Profile menu option component
**Features**:

- Profile-specific styling
- Settings navigation
- Icon and text display
- Consistent design

### Academic Widgets

#### 1. Homework Card: `lib/presentation/widgets/homework_card.dart`

**Purpose**: Homework display and management
**Features**:

- Subject grid layout
- Homework information display
- Due date indicators
- Completion status

#### 2. Homework Todo Item: `lib/presentation/widgets/homework_todo_item.dart`

**Purpose**: Individual homework item component
**Features**:

- Homework details display
- Subject color coding
- Due date information
- Completion checkbox

#### 3. Exams Results Card: `lib/presentation/widgets/exams_results_card.dart`

**Purpose**: Academic results display (renamed from "Results" to "Academics" in UI)
**Features**:

- Academic results grid layout
- Score display
- Subject information
- Performance indicators
- **UI Consistency**: Now displays as "Academics" in explore screen to match home screen terminology

#### 4. Timetable Period Card: `lib/presentation/widgets/timetable_period_card.dart`

**Purpose**: Individual timetable period display
**Features**:

- Period information
- Subject color coding
- Time slot display
- Teacher information

### Financial Widgets

#### 1. Fees Card: `lib/presentation/widgets/fees_card.dart`

**Purpose**: Fee information display
**Features**:

- Fee summary display
- Payment status indicators
- Due date information
- Payment actions

### Communication Widgets

#### 1. Multimedia Card: `lib/presentation/widgets/multimedia_card.dart`

**Purpose**: Multimedia content display
**Features**:

- Media preview
- File type indicators
- Metadata display
- Action buttons

#### 2. Multimedia Item: `lib/presentation/widgets/multimedia_item.dart`

**Purpose**: Individual multimedia item component
**Features**:

- File type icons
- Thumbnail display
- File information
- Download/play actions

#### 3. Chat List Item: `lib/presentation/widgets/chat_list_item.dart`

**Purpose**: Chat list item component
**Features**:

- Chat information display
- Avatar and group name
- Last message preview
- Unread count badges

#### 4. Chat Message Bubble: `lib/presentation/widgets/chat_message_bubble.dart`

**Purpose**: Individual chat message display with WhatsApp-style selection
**Features**:

- Message bubble styling with selection highlighting
- Sender information
- Message type support (text, document, video, link)
- Search highlighting
- Performance optimization with RepaintBoundary
- Long-press selection (300ms custom duration)
- Visual feedback for selected state

**Advanced Features**:

- **Selection System**: Long-press to select with custom 300ms duration
- **Visual Feedback**: Selection highlighting with 0xFF4C4C4C color
- **Multi-Selection Support**: Tap additional messages to select multiple
- **External State Sync**: Synchronizes with parent selection state
- Different bubble styles for sent/received messages
- File attachment display
- Video thumbnail support
- Link preview functionality
- Search result highlighting

#### 5. Chat Date Separator: `lib/presentation/widgets/chat_date_separator.dart`

**Purpose**: Date separator display in chat conversations
**Features**:

- Smart date formatting ("Today", "Yesterday", specific dates)
- Custom styling with dark theme colors
- Clean, minimal design without decorative lines
- WhatsApp-style appearance

**Advanced Features**:

- **Smart Date Logic**: Automatically converts dates to relative format
- **Custom Styling**: 0xFF13181C background with 0xFF91969A text
- **Typography**: Bold text (FontWeight.w600) for better readability
- **Responsive Design**: Adapts to different screen sizes
- **Theme Integration**: Works with both light and dark themes

#### 5. Support Ticket Card: `lib/presentation/widgets/support_ticket_card.dart`

**Purpose**: Support ticket display
**Features**:

- Ticket information
- Status indicators
- Priority levels
- Action buttons

#### 6. Notification Item: `lib/presentation/widgets/notification_item.dart`

**Purpose**: Individual notification display
**Features**:

- Notification content
- Timestamp information
- Read/unread status
- Action handling

### UI Utilities

#### 1. Skeletons: `lib/presentation/widgets/skeletons.dart`

**Purpose**: Loading placeholder components (currently disconnected for immediate navigation)
**Features**:

- Skeleton loading animations for all major screens
- Placeholder layouts with shimmer effects
- Consistent design across the app
- Performance optimized with RepaintBoundary
- **Preserved for Future Use**: All skeleton components are intact and ready for backend integration
- **Current Status**: Disconnected from navigation to provide immediate screen transitions
- **Component Updates**: Renamed `ExamsSkeleton` to `AcademicsSkeleton` for consistency with feature naming

#### 2. Loading Indicator Screen: `lib/presentation/widgets/loading_indicator_screen.dart`

**Purpose**: Full-screen loading display
**Features**:

- Loading animation
- Progress indicators
- Customizable messages
- Consistent styling

#### 3. Glassmorphism Card: `lib/presentation/widgets/glassmorphism_card.dart`

**Purpose**: Glass-style container component
**Features**:

- Blur effects
- Transparency
- Modern design
- Customizable styling

#### 4. Clean Feature Card: `lib/presentation/widgets/clean_feature_card.dart`

**Purpose**: Clean feature display component
**Features**:

- Minimalist design
- Icon and text display
- Navigation functionality
- Consistent styling

#### 5. Clean Category Filter: `lib/presentation/widgets/clean_category_filter.dart`

**Purpose**: Category filtering component
**Features**:

- Filter options
- Selection state
- Smooth animations
- Consistent design

#### 6. Clean Search Bar: `lib/presentation/widgets/clean_search_bar.dart`

**Purpose**: Search functionality component
**Features**:

- Search input field
- Clear functionality
- Search suggestions
- Consistent styling

#### 7. Explore Card: `lib/presentation/widgets/explore_card.dart`

**Purpose**: Explore section card component
**Features**:

- Feature information display
- Navigation functionality
- Icon and description
- Consistent design

#### 8. Homework Attachment Widget: `lib/presentation/widgets/homework_attachment_widget.dart`

**Purpose**: Homework file attachment display and management
**Features**:

- File attachment preview
- Download functionality
- File type indicators
- Attachment metadata display

#### 9. Paid Tag: `lib/presentation/widgets/paid_tag.dart`

**Purpose**: Payment status indicator tag component

**🎨 Code Structure & Customization Points**:

```dart
Container(
  // 📏 TAG DIMENSIONS - Modify padding for size
  padding: const EdgeInsets.symmetric(
    horizontal: 8,    // Left/right padding (change for width)
    vertical: 4,      // Top/bottom padding (change for height)
  ),

  // 🎨 TAG STYLING - Customize appearance
  decoration: BoxDecoration(
    // Background color based on theme
    color: isDarkMode
        ? Colors.green.withValues(alpha: 0.9)    // Dark mode: solid green
        : Colors.green.withValues(alpha: 0.1),   // Light mode: light green

    borderRadius: BorderRadius.circular(16),     // Corner roundness

    // Border (only in light mode)
    border: isDarkMode ? null : Border.all(
      color: Colors.green,    // Border color
      width: 1,              // Border thickness
    ),
  ),

  // 📝 TEXT STYLING - Customize text appearance
  child: Text(
    'PAID',                  // Text content (change status text)
    style: TextStyle(
      color: isDarkMode ? Colors.white : Colors.green,  // Text color
      fontSize: 10,          // Text size (modify for different sizes)
      fontWeight: FontWeight.bold,                      // Text weight
    ),
  ),
)
```

**🔧 Key Customization Areas**:

- **Size**: Modify `padding` values for tag dimensions
- **Colors**: Change `Colors.green` to different status colors
- **Border Radius**: Adjust `BorderRadius.circular()` for roundness
- **Text**: Change font size, weight, and content
- **Theme Behavior**: Modify light/dark mode color logic
- **Border**: Customize border width and color

**Features**:

- Theme-aware styling (light/dark mode support)
- Compact payment status display
- Green color scheme for paid status
- Rounded border design with consistent padding

#### 10. Account Switcher Widget: `lib/presentation/widgets/account_switcher_widget.dart`

**Purpose**: Account switching interface widget
**Features**:

- Account selection interface
- Smooth switching animations
- Account validation feedback
- Multi-account support

#### 11. Optimized List Item: `lib/presentation/widgets/optimized_list_item.dart`

**Purpose**: Performance-optimized list item component
**Features**:

- Reduced rebuild frequency
- Memory-efficient rendering
- Optimized for large lists
- Enhanced scroll performance

#### 12. Profile Error Widgets: `lib/presentation/widgets/profile/profile_error_widgets.dart`

**Purpose**: Profile error handling widgets
**Features**:

- Profile-specific error displays
- Error recovery interfaces
- User-friendly error messages
- Retry functionality

#### 13. Profile Loading Widgets: `lib/presentation/widgets/profile/profile_loading_widgets.dart`

**Purpose**: Profile loading state widgets
**Features**:

- Profile-specific loading indicators
- Skeleton loading for profile screens
- Progressive loading states
- Performance-optimized loading animations

### Animation Utilities

#### 1. Animated Routes: `lib/presentation/utils/animated_routes.dart`

**Purpose**: Custom route transition animations (skeleton functionality preserved for future use)
**Features**:

- GifGateRoute with skeleton loading capability
- Smooth transitions with customizable reveal timing
- Loading placeholders with skeleton builders
- Performance optimization with AnimatedSwitcher
- **Current Implementation**: Using standard MaterialPageRoute for immediate navigation
- **Future Ready**: Skeleton builder functionality preserved for backend integration

## 🔧 Platform Layer

### Android Configuration

#### 1. MainActivity.kt: `android/app/src/main/kotlin/com/example/newstd/MainActivity.kt`

**Purpose**: Android-specific configurations and optimizations
**Features**:

- MethodChannel for display configuration
- High refresh rate enforcement
- System UI management
- Performance optimizations

**Key Methods**:

- `setRefreshRate`: Configure display refresh rate
- `forceHighRefreshRate`: Enforce high refresh rate
- `getMaxRefreshRate`: Get maximum supported rate
- `getSupportedRefreshRates`: List all supported rates

#### 2. Android Resources

**Styles**: `android/app/src/main/res/values/styles.xml`

- Light theme system UI colors
- Navigation bar styling
- Status bar configuration

**Night Styles**: `android/app/src/main/res/values-night/styles.xml`

- Dark theme system UI colors
- Dark mode navigation bar
- Dark status bar configuration

### iOS Configuration

**Standard Flutter iOS scaffolding** with no custom platform channels currently implemented.

### Web Configuration

**Standard Flutter web scaffolding** with optimized assets and manifest configuration.

### Desktop Configuration

**Standard Flutter desktop scaffolding** for Windows, macOS, and Linux platforms.

## 📁 Assets Organization

### Images: `assets/images/`

- `school_logo.png`: Main school logo
- `DiGiSchool_logo.png`: Digital school branding
- `chat_background.png`: Chat interface background
- `G.png`: Google logo for sign-in button

### Icons: `assets/icons/`

**Core Feature Icons**:

- `homework.png`, `fees.png`, `multimedia.png`
- `exams.png`, `document.png`, `support.png`
- `timtable.png`, `timtable1.png`: Timetable icons

**Glass-Style Icons** (Modern glassmorphism variants):

- `glass_attendance.png`, `glass_calendar.png`
- `glass_document.png`, `glass_fees.png`
- `glass_homework.png`, `glass_library.png`
- `glass_messages.png`, `glass_noticeboard.png`
- `glass_reports.png`, `glass_results.png`
- `glass_support.png`, `glass_timetable.png`

**Subject-Specific Icons**:

- `maths.png`, `physics.png`: Subject-specific visual identifiers

### Animations: `assets/animations/`

- `success_animation.json`: Lottie asset used by the Success Screen

### Fonts: `assets/fonts/`

Reserved for custom font implementations (currently using Google Fonts).

## 🧪 Testing Architecture

### Unit Tests: `test/`

**Purpose**: Individual component and function testing

#### 1. App Router Test: `test/app_router_test.dart`

**Purpose**: Route generation and navigation testing
**Features**:

- Route parameter testing
- Navigation logic validation
- Error handling verification

#### 2. Display Config Service Test: `test/display_config_service_test.dart`

**Purpose**: Display configuration service testing
**Features**:

- Refresh rate detection testing
- Configuration validation
- Error handling verification

#### 3. Login Flow Test: `test/login_flow_test.dart`

**Purpose**: Authentication flow testing
**Features**:

- Login process validation
- State management testing
- Navigation verification

#### 4. Main App Refresh Rate Test: `test/main_app_refresh_rate_test.dart`

**Purpose**: High refresh rate integration testing
**Features**:

- Display mode configuration testing
- Performance validation
- System integration verification

### Navigation Tests: `test/navigation/`

**Purpose**: Navigation flow and routing testing

#### 1. Auth Flow Test: `test/navigation/auth_flow_test.dart`

**Purpose**: Authentication navigation testing
**Features**:

- Login to dashboard flow
- Account selection testing
- Route validation

#### 2. Home Navigation Test: `test/navigation/home_navigation_test.dart`

**Purpose**: Dashboard navigation testing
**Features**:

- Tab navigation testing
- Feature access validation
- State management verification

### Performance Tests: `test/performance/`

**Purpose**: Performance and optimization testing

#### 1. Manual 120Hz Validation: `test/performance/manual_120hz_validation.dart`

**Purpose**: Manual refresh rate validation
**Features**:

- Display mode verification
- Performance metrics collection
- User experience validation

#### 2. Multimedia Scroll Performance Test: `test/performance/multimedia_scroll_performance_test.dart`

**Purpose**: Chat and multimedia scrolling performance
**Features**:

- Scroll smoothness testing
- Performance optimization validation
- UI responsiveness verification

#### 3. Refresh Rate Performance Test: `test/performance/refresh_rate_performance_test.dart`

**Purpose**: Refresh rate performance validation
**Features**:

- Frame rate testing
- Performance metrics collection
- Optimization verification

#### 4. Simple 120Hz Validation Test: `test/performance/simple_120hz_validation_test.dart`

**Purpose**: Basic refresh rate validation
**Features**:

- Display mode testing
- Basic performance verification
- Error handling testing

### Screen Tests: `test/screens/`

**Purpose**: Individual screen component testing

#### 1. Account Selection Screen Test: `test/screens/account_selection_screen_test.dart`

**Purpose**: Account selection functionality testing
**Features**:

- Account list display testing
- Selection functionality validation
- Navigation verification

### Widget Tests: `test/widgets/`

**Purpose**: Individual widget component testing

#### 1. Account Card Test: `test/widgets/account_card_test.dart`

**Purpose**: Account card widget testing
**Features**:

- Widget rendering testing
- Interaction validation
- State management verification

### Integration Tests: `integration_test/`

**Purpose**: End-to-end application testing

#### 1. Refresh Rate Integration Test: `integration_test/refresh_rate_integration_test.dart`

**Purpose**: Complete refresh rate integration testing
**Features**:

- Full app boot testing
- Display configuration validation
- Navigation and interaction testing
- Performance verification

## 🔄 Data Flow and State Management

### State Management Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   UI Widgets    │◄──►│   Providers     │◄──►│   Models        │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   SharedPrefs   │    │   Services      │    │   Hive DB       │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Current Provider Implementation

- **ThemeProvider**: Global theme state with persistence
- **AuthProvider**: Authentication state management
- **DashboardProvider**: Dashboard data and announcements
- **HomeworkProvider**: Homework state and filtering
- **MultimediaProvider**: Chat and multimedia data
- **ChatDetailProvider**: Individual chat conversation data
- **MediaViewerProvider**: Media file organization and categorization

### Data Persistence Strategy

1. **SharedPreferences**: User preferences, authentication state, theme settings
2. **Hive**: Local database for structured data (future implementation)
3. **Providers**: In-memory state management with persistence hooks

### Key Data Flows

#### Authentication Flow

1. `SplashScreen` → Check SharedPreferences for login state
2. `LoginScreen` → Set authentication state via AuthProvider
3. `AccountSelectionScreen` → Save selected account to SharedPreferences
4. `DashboardScreen` → Load account data and initialize providers

#### Theme Management Flow

1. `ProfileScreen` → Toggle theme via ThemeProvider
2. `ThemeProvider` → Update SharedPreferences and notify listeners
3. `StudentApp` → Rebuild with new theme configuration
4. `SystemUIHelper` → Update system UI colors to match theme

#### Dashboard Data Flow

1. `DashboardProvider` → Load announcements and live updates from mock data
2. `HomeScreen` → Display data with carousel and grid animations
3. User interactions → Update provider state and trigger UI rebuilds
4. UI updates → Reflect changes immediately with smooth animations

#### Chat and Multimedia Flow

1. `MultimediaProvider` → Manage chat list and categories
2. `ChatDetailProvider` → Handle individual conversation data
3. `MediaViewerProvider` → Organize and categorize media files
4. Real-time updates → Sync across all related UI components

## 🚀 Performance Optimizations

### Display Performance

- **120Hz Refresh Rate**: Automatic detection and configuration via DisplayConfigService
- **High-Performance Scroll Behavior**: Custom scroll physics for smooth interactions
- **Scroll Physics Optimization**: Implemented `ClampingScrollPhysics` to prevent infinite scrolling across all screens
- **RepaintBoundary**: Strategic placement in complex widgets for rendering optimization
- **Image Cache Optimization**: Configured for 1000 images / 50MB cache limit
- **Scroll Behavior Consistency**: Standardized scroll physics across entire application for optimal performance

### Memory Management

- **Disabled AutomaticKeepAlives**: Better memory usage in scrollable widgets
- **Strategic RepaintBoundary**: Placement in chat messages and complex UI components
- **Proper Animation Controller Disposal**: Prevents memory leaks
- **Optimized ListView**: Using itemExtent for consistent performance

### UI Performance

- **Immediate Navigation**: Fast screen transitions without loading delays
- **Skeleton Components Preserved**: Ready for backend integration when needed
- **Image Pre-caching**: Dashboard icons pre-cached for instant display
- **Cached Network Images**: Optimized image loading with caching
- **Edge-to-Edge System UI**: Modern full-screen experience

### Testing and Validation

- **Performance Tests**: Comprehensive refresh rate and scroll performance testing
- **Integration Tests**: End-to-end performance validation
- **Manual Validation**: 120Hz validation reports and metrics
- **Error Handling**: Robust error handling for display configuration failures

## 📋 Development Guidelines

### File Naming Conventions

- **Screens**: `feature_screen.dart` (e.g., `login_screen.dart`)
- **Widgets**: `descriptive_widget.dart` (e.g., `animated_button.dart`)
- **Models**: `entity_model.dart` (e.g., `chat_model.dart`)
- **Providers**: `feature_provider.dart` (e.g., `theme_provider.dart`)
- **Services**: `feature_service.dart` (e.g., `display_config_service.dart`)

### Code Organization Principles

1. **Separation of Concerns**: Clear boundaries between presentation, business logic, and data
2. **Reusability**: Shared widgets and utilities for consistent UI
3. **Performance First**: Optimizations built into the architecture
4. **Testability**: Comprehensive testing strategy with unit, widget, and integration tests
5. **Maintainability**: Clear documentation and consistent patterns

## 👤 Profile Functionality Enhancement

### Complete Profile Management System

The app now includes a comprehensive profile management system with the following features:

#### Profile Screens

- **Personal Details Screen**: User information management with editing capabilities
- **Notification Settings Screen**: Comprehensive notification preference management
- **Privacy & Security Screen**: Privacy controls and security settings
- **About DigiSchool Screen**: App information, version details, and support

#### Profile-Specific Components

- **Profile Models**: Dedicated data structures for profile information
- **Profile Providers**: State management for profile functionality
- **Profile Widgets**: Specialized UI components for profile screens
- **Profile Performance Monitoring**: Optimized performance tracking

#### Profile Features

- **Account Switching**: Multi-account management with smooth transitions
- **Settings Persistence**: Optimized SharedPreferences usage
- **Error Handling**: Comprehensive error handling with user-friendly messages
- **Loading States**: Optimized loading indicators and skeleton screens

### Future Enhancements

- **Real API Integration**: Replace mock data with actual backend services
- **Hive Database**: Implement local database for offline functionality
- **Push Notifications**: Real-time notification system
- **Advanced Animations**: Lottie animations for enhanced user experience
- **Accessibility**: Enhanced accessibility features and testing
- **Internationalization**: Multi-language support
- **Biometric Authentication**: Fingerprint and face recognition for security
- **Data Export**: Profile data export and backup functionality

## 🎨 Complete Styling & Customization Guide

### 🎯 Quick Style Changes Reference

#### Colors & Branding

```dart
// 📍 Location: lib/core/theme/app_theme.dart
static const Color primaryColor = Color(0xFF3B82F6);     // Main brand color
static const Color secondaryColor = Color(0xFF10B981);   // Accent color
static const Color errorColor = Color(0xFFEF4444);       // Error states
```

#### Typography & Fonts

```dart
// 📍 Location: lib/core/theme/app_theme.dart
static TextTheme _textTheme(Color color) {
  final baseTextTheme = GoogleFonts.quicksandTextTheme();  // Change font family here
  return baseTextTheme.copyWith(
    headlineLarge: baseTextTheme.headlineLarge?.copyWith(
      fontSize: 32,           // Modify font sizes
      fontWeight: FontWeight.w600,  // Change font weights
    ),
  );
}
```

#### Component Dimensions

```dart
// 📍 Buttons: lib/presentation/widgets/animated_button.dart
height: 56,                    // Button height
borderRadius: BorderRadius.circular(16),  // Button roundness

// 📍 Cards: Various widget files
padding: EdgeInsets.all(16),   // Internal spacing
margin: EdgeInsets.all(8),     // External spacing
```

### 🏗️ Layout Customization Points

#### Grid Layouts

```dart
// 📍 Location: lib/presentation/screens/dashboard/home_screen.dart
SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,        // Columns (1=single, 3=triple column)
  crossAxisSpacing: 20,     // Horizontal gap between items
  mainAxisSpacing: 36,      // Vertical gap between items
  childAspectRatio: 0.95,   // Width/height ratio (1.0=square)
)
```

#### Spacing & Padding

```dart
// Common spacing patterns throughout the app:
EdgeInsets.all(16)                    // Equal padding all sides
EdgeInsets.symmetric(horizontal: 20)  // Left/right padding only
EdgeInsets.fromLTRB(20, 16, 20, 16)  // Custom padding each side
SizedBox(height: 16)                  // Vertical spacing
SizedBox(width: 8)                    // Horizontal spacing
```

### 🎭 Animation Customization

#### Animation Durations

```dart
// 📍 Various animation files
Duration(milliseconds: 200)   // Fast animations
Duration(milliseconds: 300)   // Standard animations
Duration(milliseconds: 500)   // Slow animations
```

#### Animation Curves

```dart
Curves.easeInOut     // Smooth start and end
Curves.bounceOut     // Bouncy effect
Curves.elasticOut    // Elastic effect
```

### 🔧 Common Customization Tasks

#### Change App Colors

1. **Primary Color**: Edit `primaryColor` in `app_theme.dart`
2. **Secondary Color**: Edit `secondaryColor` in `app_theme.dart`
3. **Background**: Edit `lightBackground`/`darkBackground`

#### Modify Button Appearance

1. **Size**: Change `height` and `width` in `animated_button.dart`
2. **Shape**: Modify `borderRadius` values
3. **Colors**: Edit gradient colors or use solid colors

#### Adjust Grid Layout

1. **Columns**: Change `crossAxisCount` in grid delegates
2. **Spacing**: Modify `crossAxisSpacing` and `mainAxisSpacing`
3. **Item Size**: Adjust `childAspectRatio`

#### Update Typography

1. **Font Family**: Change `GoogleFonts.quicksandTextTheme()` to different font
2. **Sizes**: Modify `fontSize` values in `_textTheme()`
3. **Weights**: Change `FontWeight` values

### 📱 Responsive Design Points

#### Screen Size Adaptations

```dart
// Get screen dimensions
final screenWidth = MediaQuery.of(context).size.width;
final screenHeight = MediaQuery.of(context).size.height;

// Responsive grid columns
crossAxisCount: screenWidth > 600 ? 3 : 2,  // More columns on tablets

// Responsive padding
padding: EdgeInsets.symmetric(
  horizontal: screenWidth * 0.05,  // 5% of screen width
),
```

#### Breakpoint Considerations

- **Mobile**: < 600px width (2 columns, smaller padding)
- **Tablet**: 600-1200px width (3 columns, medium padding)
- **Desktop**: > 1200px width (4+ columns, larger padding)

This comprehensive structure provides a solid foundation for a modern, performant Flutter application with room for future growth and enhancements.

## 📊 Performance Optimizations & Monitoring

### Display Performance

- **120Hz Refresh Rate**: Automatic detection and configuration
- **Smooth Scrolling**: Custom scroll physics and behavior
- **Image Caching**: Optimized image loading and caching
- **RepaintBoundary**: Strategic widget isolation for performance

### Memory Management

- **Image Cache Configuration**: 50MB limit with 1000 image maximum
- **ListView Optimization**: Item extent and cache extent configuration
- **Widget Caching**: Strategic use of const constructors
- **Memory Monitoring**: Performance logging and debugging
- **Optimized Preferences**: Batched writes and caching for SharedPreferences

### UI Performance

- **Skeleton Loading**: Placeholder UI during loading
- **Animated Routes**: Smooth transitions with loading states
- **Optimized Animations**: Hardware-accelerated animations
- **Efficient Rebuilds**: Minimal widget rebuilds through proper state management
- **Profile Performance Monitoring**: Specialized monitoring for profile screens
- **Immediate Navigation**: Fast screen transitions without loading delays for enhanced user experience
- **Scroll Performance**: Consistent scroll behavior with `ClampingScrollPhysics` across all screens
- **Profile Image Optimization**: Efficient avatar loading with fallback handling for smooth performance

### Performance Monitoring Tools

- **Performance Monitor**: General performance metrics collection
- **Profile Performance Monitor**: Profile-specific performance tracking
- **Performance Test Utils**: Utilities for performance testing
- **Performance Audit Reports**: Comprehensive performance analysis

## 🔧 Configuration and Dependencies

### Key Dependencies (pubspec.yaml)

```yaml
# State Management
flutter_riverpod: ^2.4.9

# UI & Animations
google_fonts: ^6.1.0
flutter_animate: ^4.3.0
lottie: ^2.7.0
shimmer: ^3.0.0

# Storage & Data
hive: ^2.2.3
hive_flutter: ^1.1.0
shared_preferences: ^2.2.2

# Network & Images
cached_network_image: ^3.3.0
dio: ^5.4.0

# Performance
flutter_displaymode: ^0.6.0

# Files & PDFs
path_provider: ^2.1.3
open_file: ^3.3.2
pdf: ^3.10.8
printing: ^5.11.1

# Payment & QR Code
qr_flutter: ^4.1.0
image_picker: ^1.0.7

# Utilities
intl: ^0.19.0
url_launcher: ^6.2.2
```

### Development Dependencies

```yaml
# Testing
flutter_test: sdk: flutter
integration_test: sdk: flutter

# Code Quality
flutter_lints: ^3.0.0

# Code Generation
hive_generator: ^2.0.1
build_runner: ^2.4.7
```

## 📋 Common Development Tasks

### Adding a New Feature

1. **Create Screen**: Add under `lib/presentation/screens/<feature>/`
2. **Add Widgets**: Create reusable widgets in `lib/presentation/widgets/`
3. **Define Route**: Add route in `lib/core/router/app_router.dart`
4. **Create Provider**: Add state management in `lib/core/providers/`
5. **Add Models**: Define data structures in `lib/core/models/`
6. **Update Navigation**: Add to dashboard or explore screens
7. **Write Tests**: Add unit and widget tests

### Modifying Theme

1. **Update Colors**: Modify `lib/core/theme/app_theme.dart`
2. **Test Changes**: Verify in light and dark modes
3. **Update System UI**: Ensure `SystemUIHelper` compatibility
4. **Validate Performance**: Check for any performance impacts

### Adding New Data Models

1. **Create Model**: Add to `lib/core/models/`
2. **Add Provider**: Create corresponding provider
3. **Update UI**: Modify screens to use new model
4. **Add Persistence**: Implement SharedPreferences or Hive storage
5. **Write Tests**: Add model and provider tests

### Performance Optimization

1. **Identify Bottlenecks**: Use Flutter DevTools
2. **Add RepaintBoundary**: Isolate expensive widgets
3. **Optimize Images**: Use cached_network_image and proper sizing
4. **Review Animations**: Ensure hardware acceleration
5. **Test Scrolling**: Verify smooth performance

### Scroll Physics Optimization

The app now uses `ClampingScrollPhysics` across **ALL** scrollable widgets to prevent infinite scrolling issues and provide consistent user experience:

**Files Updated:**

- `lib/main.dart`: Global scroll behavior configuration with `HighPerformanceScrollBehavior`
- `lib/core/utils/performance_utils.dart`: Optimized scroll physics constant
- **All screen files**: Individual scroll physics implementation across the entire application

**Key Changes:**

- **Comprehensive Implementation**: Replaced `BouncingScrollPhysics` with `ClampingScrollPhysics` in every scrollable widget
- **Global Standardization**: Added `physics: const ClampingScrollPhysics()` to all `ListView`, `SingleChildScrollView`, `GridView`, and other scrollable components
- **Updated Scroll Behavior**: Modified `HighPerformanceScrollBehavior` in main.dart for consistent behavior
- **Cross-Screen Consistency**: Standardized scroll behavior across home, explore, profile, multimedia, and all other screens
- **Performance Improvement**: Eliminated infinite scrolling issues that could cause performance degradation

**Screens with Updated Scroll Physics:**

- Home Screen (`home_screen.dart`)
- Explore Screen (`explore_screen.dart`)
- Profile Screen (`profile_screen.dart`)
- Multimedia Screen (`multimedia_screen.dart`)
- Chat Detail Screen (`chat_detail_screen.dart`)
- Notice Board Screen (`notice_board_screen.dart`)
- Support Screen (`support_screen.dart`)
- And all other scrollable screens throughout the application

## 👤 Avatar System & Profile Image Integration

### Enhanced Avatar Management System

The app now includes a comprehensive avatar system with gender-based image selection, proper asset management, and consistent fallback handling across all profile-related screens:

#### Avatar System Implementation

**Purpose**: Provide real user profile images with intelligent fallback handling
**Features**:

- **Gender-Based Avatars**: Automatic avatar selection based on student names
- **Asset Management**: Proper image loading from `assets/images/` directory
- **Error Handling**: Graceful fallbacks when images fail to load
- **Performance Optimized**: Efficient widget management and const constructors

#### AvatarUtils Class: `lib/core/utils/avatar_utils.dart`

**Core Functionality**:

- **Student Gender Mapping**:
  - Pratibha → female.png
  - Aman Khanna → male.png
  - Aryan Khanna → male.png
- **Multiple Avatar Methods**:
  - `buildGenderAvatarWithImageAsset()`: Primary method with error handling
  - `buildGenderAvatar()`: Alternative with background image
  - `buildSimpleAvatar()`: Ultra-simple implementation
- **Fallback System**: Professional placeholder avatars when images fail

**Technical Implementation**:

```dart
// Gender-based avatar selection
static String getStudentGender(String studentName) {
  return _studentGenderMap[studentName] ?? 'male';
}

// Primary avatar building method
static Widget buildGenderAvatarWithImageAsset({
  required String studentName,
  required double radius,
  Color? backgroundColor,
}) {
  final avatarPath = getAvatarAssetPath(studentName);
  return CircleAvatar(
    radius: radius,
    backgroundColor: backgroundColor,
    child: ClipOval(
      child: Image.asset(
        avatarPath,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildPlaceholderAvatar(radius);
        },
      ),
    ),
  );
}
```

#### Screens with Avatar Integration

**1. Account Selection Screen (`account_selection_screen.dart`)**

- ✅ **Real Avatar Images**: Gender-based profile pictures instead of placeholders
- ✅ **Performance Optimized**: Const constructors and efficient state management
- ✅ **Smooth Animations**: Optimized entrance animations (100-500ms delays)
- ✅ **Theme Integration**: Dark/light mode aware colors and styling

**2. Home Screen (`home_screen.dart`)**

- ✅ **User Header Avatar**: Real profile image in header using AvatarUtils
- ✅ **Interface Cleanup**: Removed debug "Direct Asset Test" section
- ✅ **Professional Appearance**: Clean, production-ready interface
- ✅ **Account Switching**: Enhanced with proper avatar support

**3. Profile Screen (`profile_screen.dart`)**

- ✅ **Main Profile Avatar**: Real user image with fallback handling
- ✅ **Account Management**: Profile image support in switching dialogs
- ✅ **Settings Navigation**: Avatar context throughout profile features

**4. User Account Screen (`user_account_screen.dart`)**

- ✅ **Profile Management**: Avatar editing and selection interface
- ✅ **Fallback Display**: Consistent placeholder when no image available

**5. Account Switching Interfaces**

- ✅ **Bottom Sheet Management**: Profile image display in switching dialogs
- ✅ **Consistent Behavior**: Same avatar handling across all interfaces

#### Asset Management

**Image Assets**:

- `assets/images/male.png` (1.9MB) - Male student avatars
- `assets/images/female.png` (1.5MB) - Female student avatars
- Properly declared in `pubspec.yaml` for Flutter asset system

**Fallback System**:

- Professional placeholder avatars with person icons
- Theme-aware colors and sizing
- Consistent appearance across all screens

#### Key Benefits

**User Experience**:

- ✅ **Real Profile Images**: Actual user photos instead of generic placeholders
- ✅ **Visual Consistency**: Professional appearance across all screens
- ✅ **Gender Recognition**: Intelligent avatar selection based on names

**Performance**:

- ✅ **Optimized Widgets**: Const constructors for better rebuild performance
- ✅ **Efficient Loading**: Proper asset management and error handling
- ✅ **Memory Management**: Efficient widget reuse and state management

**Development**:

- ✅ **Clean Code**: Well-organized AvatarUtils class with clear methods
- ✅ **Maintainable**: Easy to add new students or modify avatar logic
- ✅ **Scalable**: System can easily accommodate more users and avatar types

## 🚀 Recent Optimizations & Code Cleanup

### Performance & Code Quality Improvements

**Recent Updates**: Comprehensive optimization of avatar system, interface cleanup, and performance enhancements

#### 1. Avatar System Optimization

**Account Selection Screen Enhancements**:

- ✅ **Real Avatar Images**: Replaced placeholder icons with actual user profile pictures
- ✅ **Gender-Based Selection**: Intelligent avatar mapping (Pratibha→female.png, Aman/Aryan→male.png)
- ✅ **Performance Optimized**: Const constructors for better widget rebuild performance
- ✅ **Animation Improvements**: Reduced animation delays from 200-1200ms to 100-500ms
- ✅ **Theme Integration**: Dark/light mode aware colors and styling

**AvatarUtils Class Refinement**:

- ✅ **Clean Implementation**: Removed unnecessary `simpleAssetTest()` method
- ✅ **Multiple Methods**: Provides different avatar building approaches for flexibility
- ✅ **Error Handling**: Graceful fallbacks with professional placeholder avatars
- ✅ **Asset Management**: Proper image loading from `assets/images/` directory

#### 2. Home Screen Interface Cleanup

**Debug Element Removal**:

- ✅ **Direct Asset Test Section**: Completely removed unnecessary test interface
- ✅ **Professional Appearance**: Clean, production-ready home screen
- ✅ **Maintained Functionality**: All essential features preserved

**Preserved Features**:

- ✅ **User Avatar**: Header still shows proper user avatar using AvatarUtils
- ✅ **Grid Cards**: Homework, Fees, Multimedia, Academics, Time Table, Support
- ✅ **Announcements**: Carousel and live updates working correctly
- ✅ **Navigation**: All navigation and interactions maintained

#### 3. Code Quality Improvements

**Const Constructor Optimizations**:

- ✅ **TextStyle Constructors**: Made const for Terms of Service and Privacy Policy links
- ✅ **Performance Benefits**: Flutter can optimize widget rebuilds and reuse const widgets
- ✅ **Memory Efficiency**: Const widgets are created once and reused throughout the app

**Code Analysis Results**:

- ✅ **No Syntax Errors**: All files pass Flutter analysis
- ✅ **No Linting Issues**: Clean code with proper formatting
- ✅ **Build Success**: APK builds without errors

#### 4. Asset Management Optimization

**Image Asset Configuration**:

- ✅ **Proper Declarations**: All avatar images properly declared in `pubspec.yaml`
- ✅ **File Structure**: Organized in `assets/images/` directory
- ✅ **Accessibility**: Assets are accessible and load correctly

**Avatar Images**:

- ✅ **male.png**: 1.9MB - Working correctly for male students
- ✅ **female.png**: 1.5MB - Working correctly for female students
- ✅ **Error Handling**: Graceful fallbacks when images fail to load

#### 5. Overall System Health

**Performance Metrics**:

- ✅ **Widget Rebuilds**: Optimized with const constructors
- ✅ **Memory Usage**: Efficient avatar handling and widget reuse
- ✅ **Build Time**: Fast compilation and building
- ✅ **Runtime Performance**: Smooth app execution with 120Hz refresh rate support

**Code Quality**:

- ✅ **Clean Architecture**: Well-organized, maintainable code
- ✅ **Consistent Patterns**: Avatar handling follows established patterns
- ✅ **Error Handling**: Robust fallback systems throughout
- ✅ **Documentation**: Clear comments and method descriptions

### Summary of Changes

**Files Modified**:

1. `lib/presentation/screens/auth/account_selection_screen.dart`

   - Added AvatarUtils import
   - Implemented real avatar images
   - Added const constructor optimizations
   - Updated account data with proper avatar paths

2. `lib/presentation/screens/dashboard/home_screen.dart`

   - Removed "Direct Asset Test" section
   - Cleaned up interface for production use
   - Maintained all essential functionality

3. `lib/core/utils/avatar_utils.dart`
   - Removed unnecessary `simpleAssetTest()` method
   - Fixed string interpolation optimization
   - Clean, focused avatar utility methods

**Result**: The app now provides a **professional, polished user experience** with proper avatar images, clean interfaces, and optimized performance!

## 💳 Payment System Architecture

### Payment Flow Overview

The payment system implements a three-tier status management system designed for school fee collection:

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│     UNPAID      │───▶│    PENDING      │───▶│      PAID       │
│   (Red Badge)   │    │  (Amber Badge)  │    │  (Green Badge)  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
        │                       │                       │
        ▼                       ▼                       ▼
   User clicks           User uploads           School verifies
   "Pay Now"             payment proof          and approves
```

### Key Components

#### 1. Status Management (`PaymentStatus` enum)

- **Unpaid**: Initial state, user can initiate payment
- **Pending**: Payment proof submitted, awaiting verification
- **Paid**: Payment verified and approved by school

#### 2. Payment Process Flow

1. **Fee Selection**: User selects unpaid fee from fees list
2. **QR Payment**: QR code page opens with UPI integration
3. **Payment Proof**: User uploads payment screenshot
4. **Status Update**: Automatically changes to "Pending"
5. **School Verification**: School reviews and approves
6. **Final Status**: Changes to "Paid" after verification

#### 3. Technical Implementation

- **QR Generation**: Dynamic UPI QR codes using `qr_flutter`
- **Deep Linking**: Direct UPI app integration via `url_launcher`
- **Image Handling**: Payment proof upload via `image_picker`
- **State Management**: Real-time status updates with Riverpod
- **Security**: Android-compliant file handling (no URI exposure)

### Payment Integration Points

#### Fees Screen (`fees_card.dart`)

- Manages payment status display and updates
- Handles navigation to payment page
- Provides success feedback to users
- Tracks transaction IDs and payment dates

#### Payment Page (`payment_page.dart`)

- Generates dynamic UPI QR codes
- Integrates with UPI payment apps
- Handles payment proof upload
- Returns payment submission status

#### Payment Success Screen (`payment_success_screen.dart`)

- Displays payment confirmation details
- Shows status-appropriate UI (pending vs paid)
- Generates PDF receipts for successful payments
- Provides receipt viewing functionality

## 🔍 Troubleshooting Guide

### Common Issues and Solutions

#### High Refresh Rate Not Working

1. Check `DisplayConfigService` configuration
2. Verify Android `MainActivity.kt` implementation
3. Test on supported devices
4. Check for error logs in console

#### Performance Issues

1. Use Flutter DevTools for profiling
2. Check for unnecessary rebuilds
3. Verify image cache configuration
4. Review animation performance

#### Navigation Problems

1. Verify route definitions in `AppRouter`
2. Check navigation context usage
3. Ensure proper route parameters
4. Test deep linking functionality

#### Skeleton Loader Integration (Future)

1. **Re-enabling Skeleton Loaders**: When connecting to backend APIs, replace `MaterialPageRoute` with `GifGateRoute` and add skeleton builders
2. **Skeleton Builder Setup**: Use existing skeleton components from `skeletons.dart` in navigation calls
3. **Loading States**: Implement proper loading state management in providers
4. **Performance Testing**: Verify skeleton loading doesn't impact app performance

#### State Management Issues

1. Verify provider dependencies
2. Check SharedPreferences persistence
3. Ensure proper state updates
4. Review provider lifecycle

## 📚 Additional Resources

### Documentation Files

- `README.md`: Project overview and setup
- `PERFORMANCE_OPTIMIZATION_GUIDE.md`: Performance best practices
- `docs/120hz_validation_report.md`: Refresh rate validation results

### Configuration Files

- `analysis_options.yaml`: Dart analysis configuration
- `devtools_options.yaml`: Flutter DevTools configuration
- `pubspec.yaml`: Dependencies and project configuration

### Platform Configurations

- `android/`: Android-specific configurations
- `ios/`: iOS-specific configurations
- `web/`: Web-specific configurations
- `windows/`, `macos/`, `linux/`: Desktop configurations

## 🔍 Detailed Code Breakdown: What Controls What

### 🎨 Visual Element Control Map

This section shows exactly which lines of code control specific visual elements, so you can directly modify sizes, colors, and styling.

#### App Theme System (`lib/core/theme/app_theme.dart`)

```dart
// 🎯 LINES 15-25: Main App Colors - Change these for instant color updates
static const Color primaryColor = Color(0xFF3B82F6);      // Main brand color
static const Color secondaryColor = Color(0xFF10B981);    // Accent color
static const Color lightBackground = Color(0xFFF8FAFC);   // Light mode background
static const Color darkBackground = Color(0xFF0F172A);    // Dark mode background

// 🎯 LINES 45-60: Card Colors
static const Color lightSurface = Color(0xFFFFFFFF);      // Light mode cards
static const Color darkSurface = Color(0xFF1E293B);       // Dark mode cards

// 🎯 LINES 80-95: Text Colors
static const Color lightOnSurface = Color(0xFF1E293B);    // Light mode text
static const Color darkOnSurface = Color(0xFFF1F5F9);     // Dark mode text

// 🎯 LINES 120-140: Font Sizes - Modify these for typography changes
static TextTheme _textTheme() => TextTheme(
  displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),    // Page titles
  displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),   // Section headers
  headlineLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),   // Card titles
  headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),  // Subtitles
  bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),     // Main text
  bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),    // Secondary text
  bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),     // Small text
);
```

#### Animated Button (`lib/presentation/widgets/animated_button.dart`)

```dart
// 🎯 LINES 45-55: Button Size - Change these for button dimensions
Container(
  height: 56,                    // Button height (change this number)
  width: double.infinity,        // Button width (full width)
  margin: EdgeInsets.symmetric(
    horizontal: 20,              // Left/right margins
    vertical: 8,                 // Top/bottom margins
  ),

  // 🎯 LINES 60-70: Button Shape - Change these for button appearance
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),  // Corner roundness (0-28)
    gradient: LinearGradient(                 // Button colors
      colors: [
        theme.colorScheme.primary,            // Start color
        theme.colorScheme.primary.withValues(alpha: 0.8), // End color
      ],
    ),
    boxShadow: [                             // Button shadow
      BoxShadow(
        color: theme.colorScheme.primary.withValues(alpha: 0.3),
        blurRadius: 8,                       // Shadow blur (0-20)
        offset: Offset(0, 4),               // Shadow position
      ),
    ],
  ),

  // 🎯 LINES 85-95: Button Text - Change these for text styling
  child: Text(
    text,
    style: TextStyle(
      fontSize: 16,                          // Text size
      fontWeight: FontWeight.w600,           // Text weight
      color: Colors.white,                   // Text color
    ),
  ),
)

// 🎯 LINES 100-110: Animation Settings - Change these for animation behavior
AnimationController(
  duration: Duration(milliseconds: 200),     // Animation speed
  vsync: this,
)
```

#### Dashboard Grid (`lib/presentation/screens/dashboard/home_screen.dart`)

```dart
// 🎯 LINES 180-200: Grid Layout - Change these for grid appearance
SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,                    // Number of columns (1-4)
  crossAxisSpacing: 20,                 // Horizontal gap between items
  mainAxisSpacing: 36,                  // Vertical gap between items
  childAspectRatio: 0.95,              // Item width/height ratio
)

// 🎯 LINES 220-240: Grid Item Container - Change these for item appearance
Container(
  padding: EdgeInsets.all(16),          // Internal padding
  margin: EdgeInsets.all(8),            // External margins
  decoration: BoxDecoration(
    color: theme.colorScheme.surface,   // Background color
    borderRadius: BorderRadius.circular(16), // Corner roundness
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.1),
        blurRadius: 8,                  // Shadow blur
        offset: Offset(0, 2),          // Shadow position
      ),
    ],
  ),

  // 🎯 LINES 250-270: Grid Item Content - Change these for content styling
  child: Column(
    children: [
      // Icon container
      Container(
        width: 48,                      // Icon container width
        height: 48,                     // Icon container height
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12), // Icon background roundness
        ),
        child: Icon(
          icon,
          size: 24,                     // Icon size
          color: theme.colorScheme.primary,
        ),
      ),

      SizedBox(height: 12),             // Space between icon and text

      // Title text
      Text(
        title,
        style: TextStyle(
          fontSize: 14,                 // Title font size
          fontWeight: FontWeight.w600,  // Title font weight
          color: theme.colorScheme.onSurface,
        ),
      ),
    ],
  ),
)
```

#### Live Update Cards (`lib/presentation/widgets/live_update_grid_item.dart`)

```dart
// 🎯 LINES 25-45: Card Container - Change these for card appearance
Container(
  width: double.infinity,
  height: 120,                          // Card height
  padding: EdgeInsets.all(16),          // Internal padding
  margin: EdgeInsets.symmetric(
    horizontal: 8,                      // Left/right margins
    vertical: 6,                        // Top/bottom margins
  ),

  decoration: BoxDecoration(
    color: theme.colorScheme.surface,   // Card background color
    borderRadius: BorderRadius.circular(12), // Card corner roundness
    border: Border.all(
      color: theme.colorScheme.outline.withValues(alpha: 0.2),
      width: 1,                         // Border thickness
    ),
  ),

  // 🎯 LINES 50-80: Card Content Layout - Change these for content positioning
  child: Row(
    children: [
      // Left side - Icon
      Container(
        width: 40,                      // Icon container width
        height: 40,                     // Icon container height
        decoration: BoxDecoration(
          color: _getStatusColor().withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8), // Icon background roundness
        ),
        child: Icon(
          _getStatusIcon(),
          size: 20,                     // Icon size
          color: _getStatusColor(),
        ),
      ),

      SizedBox(width: 12),              // Space between icon and text

      // Right side - Text content
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              update.title,
              style: TextStyle(
                fontSize: 14,           // Title font size
                fontWeight: FontWeight.w600, // Title font weight
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 2,              // Maximum title lines
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 4),        // Space between title and subtitle

            // Subtitle
            Text(
              update.description,
              style: TextStyle(
                fontSize: 12,           // Subtitle font size
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              maxLines: 2,              // Maximum subtitle lines
              overflow: TextOverflow.ellipsis,
            ),

            Spacer(),                   // Push timestamp to bottom

            // Timestamp
            Text(
              _formatTime(update.timestamp),
              style: TextStyle(
                fontSize: 10,           // Timestamp font size
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    ],
  ),
)
```

#### Notification Settings (`lib/presentation/screens/profile/notification_settings_screen.dart`)

```dart
// 🎯 LINES 40-60: Screen Layout - Change these for overall screen appearance
Scaffold(
  backgroundColor: theme.colorScheme.surface,  // Screen background
  appBar: AppBar(
    title: Text(
      'Notification Settings',
      style: TextStyle(
        fontSize: 20,                   // App bar title size
        fontWeight: FontWeight.w600,    // App bar title weight
      ),
    ),
    backgroundColor: Colors.transparent, // App bar background
    elevation: 0,                       // App bar shadow
  ),

  body: ListView(
    padding: EdgeInsets.all(16),        // Screen padding
    children: [
      // 🎯 LINES 70-100: Switch List Tile - Change these for switch appearance
      SwitchListTile(
        title: Text(
          'Push Notifications',
          style: TextStyle(
            fontSize: 16,               // Switch title size
            fontWeight: FontWeight.w500, // Switch title weight
            color: theme.colorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          'Receive notifications for important updates',
          style: TextStyle(
            fontSize: 14,               // Switch subtitle size
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),

        // 🎯 Switch Colors - Change these for switch styling
        activeColor: theme.colorScheme.primary,        // Active thumb color
        activeTrackColor: theme.colorScheme.primary.withValues(alpha: 0.3), // Active track
        inactiveThumbColor: Colors.grey[400],          // Inactive thumb
        inactiveTrackColor: Colors.grey[300],          // Inactive track

        value: notificationSettings.pushNotifications,
        onChanged: (value) => _updateSetting('push', value),
      ),

      // 🎯 LINES 110-120: Section Divider - Change these for divider appearance
      Divider(
        height: 32,                     // Divider spacing (total height)
        thickness: 1,                   // Divider line thickness
        color: theme.colorScheme.outline.withValues(alpha: 0.2), // Divider color
        indent: 16,                     // Left margin
        endIndent: 16,                  // Right margin
      ),
    ],
  ),
)
```

## 🚀 Recent Technical Implementations

### WhatsApp-Style Chat System

#### 1. Enhanced Message Model

- **File**: `lib/core/models/message_model.dart`
- **New Field**: Added `date` property for date separator integration
- **Purpose**: Better chat organization and date-based grouping

#### 2. Chat Date Separator Widget

- **File**: `lib/presentation/widgets/chat_date_separator.dart`
- **Features**:
  - Smart date formatting ("Today", "Yesterday", specific dates)
  - Custom styling: 0xFF13181C background, 0xFF91969A text
  - Bold typography (FontWeight.w600) for better readability
  - Clean design without decorative lines

#### 3. Enhanced Chat Message Bubble

- **File**: `lib/presentation/widgets/chat_message_bubble.dart`
- **New Features**:
  - Custom long-press duration (300ms) for faster selection
  - Visual selection feedback with 0xFF4C4C4C color
  - Multi-selection support with external state synchronization
  - WhatsApp-style selection highlighting

#### 4. Advanced Chat Detail Screen

- **File**: `lib/presentation/screens/multimedia/chat_detail_screen.dart`
- **New Functionality**:
  - Dynamic AppBar showing selection count
  - Multi-message selection (up to 2 messages for copy)
  - Conditional menu options based on selection state
  - Custom floating toast notifications
  - Automatic deselection after copying

#### 5. Custom Toast System

- **Implementation**: Floating overlay-based notifications
- **Features**:
  - Positioned at 75% screen height (WhatsApp-style)
  - Compact design with reduced padding and font sizes
  - Auto-dismiss after 2 seconds
  - Subtle shadows and rounded corners

#### 6. Home Screen UI Cleanup

- **File**: `lib/presentation/widgets/live_update_grid_item.dart`
- **Changes**: Removed decorative lines under notice cards
- **Result**: Cleaner, more modern appearance

### Technical Architecture Improvements

#### 1. State Management

- **Selection State**: Centralized message selection management
- **Provider Integration**: Enhanced chat detail provider with date support
- **State Synchronization**: Bidirectional state sync between parent and child widgets

#### 2. Performance Optimizations

- **Custom Timer**: Reduced long-press duration from 500ms to 300ms
- **RepaintBoundary**: Maintained performance optimizations
- **Efficient Rendering**: Optimized selection state updates

#### 3. User Experience Enhancements

- **Responsive Selection**: Faster, more intuitive message selection
- **Visual Feedback**: Clear selection indicators with WhatsApp-style colors
- **Smart Copy Limits**: 2-message copy limit with user disclaimers
- **Automatic Cleanup**: Selection state resets after operations

### 🎯 Quick Size & Color Change Guide

#### To Change Button Sizes:

1. **Height**: Line ~50 in `animated_button.dart` → `height: 56` (change number)
2. **Width**: Line ~51 → `width: double.infinity` (or specific number)
3. **Margins**: Line ~52-55 → `EdgeInsets.symmetric(horizontal: 20, vertical: 8)`

#### To Change Card Roundness:

1. **Dashboard Cards**: Line ~190 in `home_screen.dart` → `BorderRadius.circular(16)`
2. **Live Update Cards**: Line ~35 in `live_update_grid_item.dart` → `BorderRadius.circular(12)`
3. **General Cards**: Search for `BorderRadius.circular` and change the number

#### To Change Grid Layout:

1. **Columns**: Line ~185 in `home_screen.dart` → `crossAxisCount: 2`
2. **Horizontal Spacing**: Line ~186 → `crossAxisSpacing: 20`
3. **Vertical Spacing**: Line ~187 → `mainAxisSpacing: 36`

#### To Change App Colors:

1. **Primary Color**: Line ~15 in `app_theme.dart` → `Color(0xFF3B82F6)`
2. **Secondary Color**: Line ~16 → `Color(0xFF10B981)`
3. **Background**: Line ~17-18 → `lightBackground` and `darkBackground`

#### To Change Font Sizes:

1. **Page Titles**: Line ~125 in `app_theme.dart` → `fontSize: 32`
2. **Body Text**: Line ~130 → `fontSize: 16`
3. **Small Text**: Line ~135 → `fontSize: 12`

#### To Change Icon Sizes:

1. **Dashboard Icons**: Line ~260 in `home_screen.dart` → `size: 24`
2. **Live Update Icons**: Line ~65 in `live_update_grid_item.dart` → `size: 20`
3. **Icon Containers**: Lines ~250-255 → `width: 48, height: 48`

#### To Change Spacing:

1. **Screen Padding**: Look for `EdgeInsets.all(16)` and change the number
2. **Between Elements**: Look for `SizedBox(height: 12)` and change the number
3. **Card Margins**: Look for `EdgeInsets.symmetric` and modify values

### 🔧 Animation Speed Changes:

```dart
// Fast animations (snappy feel)
Duration(milliseconds: 150)

// Standard animations (balanced)
Duration(milliseconds: 300)

// Slow animations (smooth feel)
Duration(milliseconds: 500)
```

### 📱 Responsive Size Calculations:

```dart
// Size based on screen width
width: MediaQuery.of(context).size.width * 0.8,  // 80% of screen width

// Size based on screen height
height: MediaQuery.of(context).size.height * 0.1, // 10% of screen height

// Responsive padding
padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.04), // 4% padding
```

---

This comprehensive guide provides a complete understanding of the Student App's architecture, components, and functionality. Each section details the purpose, features, and relationships between different parts of the codebase, making it easy for developers to understand and extend the application.

## 🎨 Premium Animated Navigation Bar

### Overview

The app features a custom animated navigation bar that provides a premium, app-store-quality user experience with smooth animations and visual feedback.

### Implementation: `lib/presentation/widgets/animated_nav_bar_item.dart`

**Purpose**: Individual animated navigation bar item with premium animations
**Features**:

- **Elastic Bounce Animation**: Icons scale to 1.2x with elastic curve on selection
- **Smooth Transitions**: 300ms animation duration for responsive feel
- **Visual Feedback**: Blue indicator background (15% opacity) for selected state
- **Icon Switching**: Animated transition between outlined and filled icons
- **Text Animation**: Bold weight and color change on selection
- **Performance Optimized**: Single animation controller, efficient rebuilds
- **Lottie Ready**: Built-in support for Lottie animation upgrade

### Animation Specifications

**Icon Animation**:

```dart
Scale: 1.0 → 1.2
Curve: Curves.elasticOut
Duration: 300ms
```

**Indicator Background**:

```dart
Color: Colors.blue.withValues(alpha: 0.15)
Border Radius: 16px
Padding: 16px horizontal, 6px vertical
Transition: 200ms with Curves.easeInOut
```

**Text Animation**:

```dart
Font Size: 11px
Weight: normal → bold
Color: iconColor → selectedIconColor
Duration: 200ms
```

### Usage Example

```dart
AnimatedNavBarItem(
  icon: Icons.home_outlined,
  selectedIcon: Icons.home,
  label: 'Home',
  isSelected: _currentIndex == 0,
  onTap: () {
    setState(() => _currentIndex = 0);
    _pageController.animateToPage(0);
  },
  color: iconColor,
  selectedColor: selectedIconColor,
  // lottieAsset: 'assets/animations/nav_home.json', // Optional Lottie upgrade
)
```

### Lottie Animation Upgrade Path

The widget is designed for easy Lottie animation integration:

1. **Download Lottie Files**: Get animated icons from [LottieFiles.com](https://lottiefiles.com)

   - Search for: "home icon animated", "explore icon", "profile icon"
   - Download as JSON format
   - Keep animations under 2 seconds and 50KB

2. **Add to Assets**: Place files in `assets/animations/`

   ```
   assets/animations/nav_home.json
   assets/animations/nav_explore.json
   assets/animations/nav_profile.json
   ```

3. **Update pubspec.yaml**: Ensure files are included

   ```yaml
   flutter:
     assets:
       - assets/animations/nav_home.json
       - assets/animations/nav_explore.json
       - assets/animations/nav_profile.json
   ```

4. **Enable in Dashboard**: Uncomment `lottieAsset` parameters in `dashboard_screen.dart`
   ```dart
   lottieAsset: 'assets/animations/nav_home.json',
   ```

### Performance Considerations

- **Optimized for Older Devices**: Animations are lightweight and efficient
- **Single Animation Controller**: Minimal memory overhead
- **Efficient Rebuilds**: Only animates when selection state changes
- **No Jank**: Smooth 60fps animations on all devices
- **Lottie Optimization**: When using Lottie, animations play once (no loop)

### Design Philosophy

The animated navigation bar follows these principles:

- **Immediate Feedback**: Animations start instantly on tap
- **Smooth Transitions**: No abrupt changes, everything fades/scales smoothly
- **Clear State**: Selected item is always visually distinct
- **Premium Feel**: Elastic bounce gives app-store quality experience
- **Accessibility**: Maintains proper contrast ratios and touch targets

### Future Enhancements

Potential improvements for future versions:

- Haptic feedback on tap
- Custom animation curves per icon
- Badge support for notifications
- Long-press actions
- Swipe gestures between tabs

---

**Related Files**:

- Implementation: `lib/presentation/widgets/animated_nav_bar_item.dart`
- Usage: `lib/presentation/screens/dashboard/dashboard_screen.dart`
- Guide: `ANIMATED_NAV_BAR_GUIDE.md`
