# newstd

A comprehensive Flutter school management application with modern UI/UX design and performance optimizations.

## Project Structure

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
│           ├── animated_nav_bar_item.dart  # Premium animated navigation bar item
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

## Key Features

### 🎨 UI/UX Excellence
- **Premium Animated Navigation Bar**: Custom animated bottom navigation with elastic bounce effects
  - Smooth scale animations (1.0 → 1.2x with elastic curve)
  - Blue indicator background for selected items
  - Ready for Lottie animation upgrade
  - Optimized for older devices
- **Modern UI/UX**: Glassmorphism design with smooth animations
- **Lottie Animations**: Success screen with optimized Lottie animation playback
- **Theme Support**: Complete light/dark mode with smooth transitions

### ⚡ Performance & Optimization
- **120Hz Refresh Rate Support**: Automatic detection and configuration for high refresh rate displays
- **Performance Optimized**: Comprehensive performance monitoring and optimization
- **Smooth Animations**: Optimized animation controllers and efficient rebuilds
- **Memory Management**: Strategic caching and efficient state management
- **Scroll Physics**: Standardized `ClampingScrollPhysics` across all screens

### 🏗️ Architecture & Development
- **Multi-platform Support**: Android, iOS, Web, Windows, Linux, and macOS
- **Comprehensive Testing**: Unit, widget, integration, and performance tests
- **State Management**: Riverpod provider pattern for efficient state management
- **Modular Architecture**: Clean separation of concerns with core and presentation layers
- **Clean Code**: Well-documented codebase with clear structure

## Getting Started

This project is a comprehensive Flutter school management application.

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code
- Xcode (for iOS development)

### Installation

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the application

### Testing

- Run unit tests: `flutter test`
- Run integration tests: `flutter test integration_test/`
- Run performance tests: `flutter test test/performance/`

## Architecture

The project follows a clean architecture pattern with:
- **Core Layer**: Models, providers, services, and utilities
- **Presentation Layer**: Screens, widgets, and UI components
- **Platform Layer**: Platform-specific configurations

## Recent Updates

### Latest Features (November 2024)
- ✅ **Premium Animated Navigation Bar**: Custom animated bottom navigation with app-store quality feel
- ✅ **Success Screen Optimization**: Full Lottie animation playback with smooth navigation to dashboard
- ✅ **Account Selection Performance**: Reduced loading time from 1.6s to 1s for faster user experience
- ✅ **Navigation Optimization**: Fade-only transitions for smoother navigation on older devices
- ✅ **WhatsApp-Style Chat**: Modern chat functionality with date separators and message selection
- ✅ **Profile Management**: Complete profile system with settings and preferences
- ✅ **Payment System**: Redesigned payment flow with QR code integration

### Performance Features

- **120Hz Refresh Rate**: Automatic detection and optimal configuration
- **Performance Monitoring**: Real-time performance tracking and optimization
- **Efficient State Management**: Optimized Riverpod providers with minimal rebuilds
- **Optimized Animations**: Smooth 60fps animations on all devices
- **Memory Management**: Strategic caching and efficient resource handling
- **Scroll Optimization**: ClampingScrollPhysics for consistent scroll behavior

## Animated Navigation Bar

The app features a premium animated navigation bar with:
- **Elastic Bounce Animation**: Icons scale to 1.2x with elastic curve
- **Smooth Transitions**: 300ms animations for responsive feel
- **Visual Feedback**: Blue indicator background for selected state
- **Lottie Ready**: Built-in support for Lottie animation upgrade

### Upgrading to Lottie Animations

To add Lottie animations to the navigation bar:

1. Download animated icons from [LottieFiles.com](https://lottiefiles.com)
2. Add JSON files to `assets/animations/`:
   - `nav_home.json`
   - `nav_explore.json`
   - `nav_profile.json`
3. Update `pubspec.yaml` to include the files
4. Uncomment `lottieAsset` parameters in `dashboard_screen.dart`

See `ANIMATED_NAV_BAR_GUIDE.md` for detailed instructions.

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
