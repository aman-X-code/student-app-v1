# Integration Test Setup Notes

## Issue
The `integration_test` plugin was causing build failures in release mode because Flutter automatically registers it when integration test files are present.

## Solution
The `integration_test` dependency has been commented out in `pubspec.yaml` to prevent build issues.

## To Run Integration Tests
When you need to run integration tests:

1. Uncomment the integration_test dependency in `pubspec.yaml`:
```yaml
dev_dependencies:
  integration_test:
    sdk: flutter
```

2. Run `flutter pub get`

3. Run your integration tests:
```bash
flutter test integration_test/
```

4. After testing, comment out the dependency again to prevent release build issues.

## Integration Test Files
- `integration_test/refresh_rate_integration_test.dart` - Tests for 120Hz display functionality

## Alternative Solution
You can also create a separate `pubspec_integration.yaml` file for integration testing if you frequently need to run these tests.