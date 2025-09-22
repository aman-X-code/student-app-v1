import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';

/// Service to handle display refresh rate configuration and device capability detection
class DisplayConfigService {
  static const String _logTag = 'DisplayConfigService';

  /// Private constructor for singleton pattern
  DisplayConfigService._();

  /// Singleton instance
  static final DisplayConfigService _instance = DisplayConfigService._();

  /// Get the singleton instance
  static DisplayConfigService get instance => _instance;

  /// Current configured refresh rate
  double? _currentRefreshRate;

  /// Configuration attempt timestamp
  DateTime? _lastConfigurationAttempt;

  /// Configuration success status
  bool _lastConfigurationSuccess = false;

  /// Configuration error details
  String? _lastConfigurationError;

  /// Get the current configured refresh rate
  double? get currentRefreshRate => _currentRefreshRate;

  /// Get the last configuration attempt timestamp
  DateTime? get lastConfigurationAttempt => _lastConfigurationAttempt;

  /// Get the last configuration success status
  bool get lastConfigurationSuccess => _lastConfigurationSuccess;

  /// Get the last configuration error details
  String? get lastConfigurationError => _lastConfigurationError;

  /// Detect the device's maximum supported refresh rate
  Future<double> detectMaxRefreshRate() async {
    try {
      if (Platform.isAndroid) {
        // Use flutter_displaymode to get supported modes
        final List<DisplayMode> modes = await FlutterDisplayMode.supported;
        if (modes.isNotEmpty) {
          final maxRate = modes
              .map((mode) => mode.refreshRate)
              .reduce((a, b) => a > b ? a : b);
          _log(
              'Detected max refresh rate from flutter_displaymode: ${maxRate}Hz');
          return maxRate;
        }
      }

      // Fallback to Flutter API
      final platformDispatcher = SchedulerBinding.instance.platformDispatcher;
      final display = platformDispatcher.displays.first;
      final refreshRate = display.refreshRate;

      _log('Detected refresh rate from Flutter API: ${refreshRate}Hz');
      return refreshRate;
    } catch (e) {
      _logError('Failed to detect refresh rate', e);
      // Fallback to standard 60Hz if detection fails
      return 60.0;
    }
  }

  /// Check if the device supports high refresh rate (>60Hz)
  Future<bool> supportsHighRefreshRate() async {
    try {
      final maxRefreshRate = await detectMaxRefreshRate();
      final supports = maxRefreshRate > 60.0;
      _log(
          'Device supports high refresh rate: $supports (${maxRefreshRate}Hz)');
      return supports;
    } catch (e) {
      _logError('Failed to check high refresh rate support', e);
      return false;
    }
  }

  /// Get all supported refresh rates for the device
  Future<List<double>> getSupportedRefreshRates() async {
    try {
      if (Platform.isAndroid) {
        // Use flutter_displaymode to get all supported modes
        final List<DisplayMode> modes = await FlutterDisplayMode.supported;
        final List<double> rates =
            modes.map((mode) => mode.refreshRate).toSet().toList();
        rates.sort();
        _log('Supported refresh rates from flutter_displaymode: $rates Hz');
        return rates;
      }

      // Fallback - just return the current refresh rate
      final currentRate = await detectMaxRefreshRate();
      _log('Fallback supported refresh rates: [$currentRate] Hz');
      return [currentRate];
    } catch (e) {
      _logError('Failed to get supported refresh rates', e);
      return [60.0]; // Default fallback
    }
  }

  /// Configure the optimal refresh rate for the device
  Future<bool> configureOptimalRefreshRate() async {
    _lastConfigurationAttempt = DateTime.now();
    _logDebug(
        'Starting refresh rate configuration attempt at $_lastConfigurationAttempt');

    try {
      // First check if we're on a supported platform
      if (!_isPlatformSupported()) {
        final message =
            'Platform not supported for refresh rate configuration (Platform: ${Platform.operatingSystem})';
        _log(message);
        _lastConfigurationError = message;
        _lastConfigurationSuccess = false;
        return false;
      }

      _logDebug(
          'Platform check passed - ${Platform.operatingSystem} supports refresh rate configuration');

      if (Platform.isAndroid) {
        // Use the recommended flutter_displaymode approach
        _logDebug('Using FlutterDisplayMode.setHighRefreshRate()');

        try {
          // This is the recommended approach - much simpler and more reliable
          await FlutterDisplayMode.setHighRefreshRate();

          // Wait a moment for the change to take effect
          await Future.delayed(const Duration(milliseconds: 200));

          // Verify the setting
          final activeMode = await FlutterDisplayMode.active;
          _currentRefreshRate = activeMode.refreshRate;

          _logSuccess(
              'Successfully set high refresh rate to ${activeMode.refreshRate}Hz using setHighRefreshRate()');

          if (activeMode.refreshRate > 60) {
            _lastConfigurationSuccess = true;
            _lastConfigurationError = null;
            return true;
          } else {
            _logWarning(
                'setHighRefreshRate() did not activate high refresh rate, still at ${activeMode.refreshRate}Hz');
            _lastConfigurationSuccess = false;
            _lastConfigurationError = 'High refresh rate not activated';
            return false;
          }
        } catch (e) {
          _logError('setHighRefreshRate() failed', e);
          _lastConfigurationSuccess = false;
          _lastConfigurationError = e.toString();
          return false;
        }
      } else {
        // For non-Android platforms, just mark as successful
        _lastConfigurationSuccess = true;
        _lastConfigurationError = null;
        return true;
      }
    } catch (e) {
      _lastConfigurationSuccess = false;
      _lastConfigurationError = e.toString();
      _logError('Failed to configure optimal refresh rate', e);
      return false;
    }
  }

  /// Set a specific refresh rate
  Future<bool> _setRefreshRate(double refreshRate) async {
    _logDebug('Attempting to set refresh rate to ${refreshRate}Hz');

    try {
      if (Platform.isAndroid) {
        // Use flutter_displaymode to set the refresh rate
        final List<DisplayMode> modes = await FlutterDisplayMode.supported;
        _logDebug('Available display modes: ${modes.length}');

        for (final mode in modes) {
          _logDebug(
              'Mode: ${mode.refreshRate}Hz, ${mode.width}x${mode.height}, ID: ${mode.id}');
        }

        // Find the mode with the target refresh rate
        DisplayMode? targetMode = modes
            .where((mode) => (mode.refreshRate - refreshRate).abs() < 0.1)
            .firstOrNull;

        // If exact match not found, find the closest higher refresh rate
        if (targetMode == null) {
          final higherRates =
              modes.where((mode) => mode.refreshRate >= refreshRate);
          if (higherRates.isNotEmpty) {
            targetMode = higherRates
                .reduce((a, b) => a.refreshRate < b.refreshRate ? a : b);
          }
        }

        if (targetMode != null) {
          _logDebug(
              'Setting display mode: ${targetMode.refreshRate}Hz (ID: ${targetMode.id})');

          try {
            // Try to set the preferred mode
            await FlutterDisplayMode.setPreferredMode(targetMode);

            // Wait a bit for the change to take effect
            await Future.delayed(const Duration(milliseconds: 100));

            // Verify the setting
            final activeMode = await FlutterDisplayMode.active;
            _logDebug(
                'Active mode after setting: ${activeMode.refreshRate}Hz (ID: ${activeMode.id})');

            if ((activeMode.refreshRate - targetMode.refreshRate).abs() < 0.1) {
              _currentRefreshRate = activeMode.refreshRate;
              _logSuccess(
                  'Successfully set refresh rate to ${activeMode.refreshRate}Hz using flutter_displaymode');
              return true;
            } else {
              _logWarning(
                  'Failed to activate ${targetMode.refreshRate}Hz mode, still at ${activeMode.refreshRate}Hz');

              // Try alternative approach - set to high refresh rate mode
              try {
                await FlutterDisplayMode.setHighRefreshRate();
                await Future.delayed(const Duration(milliseconds: 100));

                final newActiveMode = await FlutterDisplayMode.active;
                _logDebug(
                    'Active mode after setHighRefreshRate: ${newActiveMode.refreshRate}Hz (ID: ${newActiveMode.id})');

                if (newActiveMode.refreshRate > 60) {
                  _currentRefreshRate = newActiveMode.refreshRate;
                  _logSuccess(
                      'Successfully set high refresh rate to ${newActiveMode.refreshRate}Hz');
                  return true;
                }
              } catch (e) {
                _logWarning('setHighRefreshRate also failed: $e');
              }

              return false;
            }
          } catch (e) {
            _logError('Failed to set preferred mode', e);
            return false;
          }
        } else {
          _logWarning('No suitable display mode found for ${refreshRate}Hz');
          return false;
        }
      }

      // Fallback for non-Android platforms
      _currentRefreshRate = refreshRate;
      _logSuccess(
          'Configured refresh rate to ${refreshRate}Hz (stored for reference)');
      return true;
    } catch (e) {
      _logError('Failed to set refresh rate to ${refreshRate}Hz', e);
      return false;
    }
  }

  /// Check if the current platform supports refresh rate configuration
  bool _isPlatformSupported() {
    // High refresh rate is primarily supported on mobile platforms
    if (kIsWeb) {
      return false;
    }

    return Platform.isAndroid || Platform.isIOS;
  }

  /// Get device information for debugging
  Future<Map<String, dynamic>> getDeviceDisplayInfo() async {
    try {
      final platformDispatcher = SchedulerBinding.instance.platformDispatcher;
      final display = platformDispatcher.displays.first;

      final info = <String, dynamic>{
        'refreshRate': display.refreshRate,
        'size': {
          'width': display.size.width,
          'height': display.size.height,
        },
        'devicePixelRatio': display.devicePixelRatio,
        'platformSupported': _isPlatformSupported(),
        'supportsHighRefreshRate': await supportsHighRefreshRate(),
        'supportedRefreshRates': await getSupportedRefreshRates(),
        'currentConfiguredRate': _currentRefreshRate,
        'maxRefreshRate': await detectMaxRefreshRate(),
      };

      // Add flutter_displaymode specific information for Android
      if (Platform.isAndroid) {
        try {
          final activeMode = await FlutterDisplayMode.active;
          final supportedModes = await FlutterDisplayMode.supported;

          info['flutter_displaymode'] = {
            'activeMode': {
              'id': activeMode.id,
              'refreshRate': activeMode.refreshRate,
              'width': activeMode.width,
              'height': activeMode.height,
            },
            'supportedModes': supportedModes
                .map((mode) => {
                      'id': mode.id,
                      'refreshRate': mode.refreshRate,
                      'width': mode.width,
                      'height': mode.height,
                    })
                .toList(),
          };
        } catch (e) {
          info['flutter_displaymode_error'] = e.toString();
        }
      }

      return info;
    } catch (e) {
      _logError('Failed to get device display info', e);
      return {
        'error': e.toString(),
        'platformSupported': _isPlatformSupported(),
      };
    }
  }

  /// Get the current active display mode
  Future<DisplayMode?> getCurrentDisplayMode() async {
    try {
      if (Platform.isAndroid) {
        final activeMode = await FlutterDisplayMode.active;
        _logDebug(
            'Current active display mode: ${activeMode.refreshRate}Hz (ID: ${activeMode.id})');
        return activeMode;
      }
      return null;
    } catch (e) {
      _logError('Failed to get current display mode', e);
      return null;
    }
  }

  /// Reset refresh rate to default (60Hz)
  Future<bool> resetToDefault() async {
    _logDebug('Resetting refresh rate to default (60Hz)');
    try {
      final success = await _setRefreshRate(60.0);
      if (success) {
        _logSuccess('Successfully reset refresh rate to default');
      }
      return success;
    } catch (e) {
      _logError('Failed to reset refresh rate to default', e);
      return false;
    }
  }

  /// Validate that the refresh rate configuration is working as expected
  Future<bool> _validateConfiguration() async {
    _logDebug('Starting refresh rate configuration validation');

    try {
      final platformDispatcher = SchedulerBinding.instance.platformDispatcher;
      final display = platformDispatcher.displays.first;
      final actualRefreshRate = display.refreshRate;

      _logDebug(
          'Validation - Configured rate: $_currentRefreshRate Hz, Actual rate: $actualRefreshRate Hz');

      final configuredRate = _currentRefreshRate;
      if (configuredRate != null) {
        // Check if the actual refresh rate matches what we configured
        final isValid = (actualRefreshRate - configuredRate).abs() < 0.1;

        if (isValid) {
          _logSuccess(
              'Validation passed - Refresh rate is correctly configured');
          return true;
        } else {
          _logWarning(
              'Validation warning - Configured rate ($configuredRate Hz) differs from actual rate ($actualRefreshRate Hz)');
          return false;
        }
      } else {
        _logWarning('Validation failed - No refresh rate was configured');
        return false;
      }
    } catch (e) {
      _logError('Validation failed due to error', e);
      return false;
    }
  }

  /// Get comprehensive configuration status for debugging
  Map<String, dynamic> getConfigurationStatus() {
    return {
      'lastAttempt': _lastConfigurationAttempt?.toIso8601String(),
      'success': _lastConfigurationSuccess,
      'error': _lastConfigurationError,
      'configuredRate': _currentRefreshRate,
      'platformSupported': _isPlatformSupported(),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Perform a comprehensive diagnostic check
  Future<Map<String, dynamic>> performDiagnostic() async {
    _logDebug('Performing comprehensive refresh rate diagnostic');

    final diagnostic = <String, dynamic>{
      'timestamp': DateTime.now().toIso8601String(),
      'platform': Platform.operatingSystem,
      'platformSupported': _isPlatformSupported(),
    };

    try {
      // Get device display info
      final deviceInfo = await getDeviceDisplayInfo();
      diagnostic['deviceInfo'] = deviceInfo;

      // Get configuration status
      diagnostic['configurationStatus'] = getConfigurationStatus();

      // Perform validation if configured
      if (_currentRefreshRate != null) {
        diagnostic['validationResult'] = await _validateConfiguration();
      }

      _logDebug('Diagnostic completed successfully');
    } catch (e) {
      diagnostic['diagnosticError'] = e.toString();
      _logError('Diagnostic failed', e);
    }

    return diagnostic;
  }

  /// Log information messages
  void _log(String message) {
    if (kDebugMode) {
      developer.log('[INFO] $message', name: _logTag);
    }
  }

  /// Log debug messages (detailed information for troubleshooting)
  void _logDebug(String message) {
    if (kDebugMode) {
      developer.log('[DEBUG] $message', name: _logTag, level: 500);
    }
  }

  /// Log success messages
  void _logSuccess(String message) {
    if (kDebugMode) {
      developer.log('[SUCCESS] $message', name: _logTag, level: 800);
    }
  }

  /// Log warning messages
  void _logWarning(String message) {
    if (kDebugMode) {
      developer.log('[WARNING] $message', name: _logTag, level: 900);
    }
  }

  /// Log error messages
  void _logError(String message, dynamic error) {
    if (kDebugMode) {
      developer.log('[ERROR] $message: $error', name: _logTag, level: 1000);
    }
  }

  /// Log configuration summary for debugging
  void logConfigurationSummary() {
    if (kDebugMode) {
      final status = getConfigurationStatus();
      _log('=== Refresh Rate Configuration Summary ===');
      _log('Last Attempt: ${status['lastAttempt'] ?? 'Never'}');
      _log('Success: ${status['success']}');
      _log('Configured Rate: ${status['configuredRate'] ?? 'None'} Hz');
      _log('Platform Supported: ${status['platformSupported']}');
      if (status['error'] != null) {
        _log('Last Error: ${status['error']}');
      }
      _log('==========================================');
    }
  }
}
