import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';

/// Simple service to handle 120Hz refresh rate configuration using the recommended approach
class SimpleDisplayConfigService {
  static const String _logTag = 'SimpleDisplayConfig';

  /// Private constructor for singleton pattern
  SimpleDisplayConfigService._();

  /// Singleton instance
  static final SimpleDisplayConfigService _instance = SimpleDisplayConfigService._();

  /// Get the singleton instance
  static SimpleDisplayConfigService get instance => _instance;

  /// Current configured refresh rate
  double? _currentRefreshRate;

  /// Configuration success status
  bool _lastConfigurationSuccess = false;

  /// Configuration error details
  String? _lastConfigurationError;

  /// Get the current configured refresh rate
  double? get currentRefreshRate => _currentRefreshRate;

  /// Get the last configuration success status
  bool get lastConfigurationSuccess => _lastConfigurationSuccess;

  /// Get the last configuration error details
  String? get lastConfigurationError => _lastConfigurationError;

  /// Configure 120Hz refresh rate using the recommended approach
  Future<bool> configureHighRefreshRate() async {
    _log('🚀 Starting high refresh rate configuration...');

    try {
      if (!Platform.isAndroid) {
        _log('⚠️ High refresh rate configuration only supported on Android');
        return false;
      }

      // Method 1: Use the recommended setHighRefreshRate() function
      _log('📱 Using FlutterDisplayMode.setHighRefreshRate()...');
      
      try {
        await FlutterDisplayMode.setHighRefreshRate();
        _log('✅ setHighRefreshRate() called successfully');
        
        // Wait for the change to take effect
        await Future.delayed(const Duration(milliseconds: 300));
        
        // Verify the result
        final activeMode = await FlutterDisplayMode.active;
        _currentRefreshRate = activeMode.refreshRate;
        
        _log('🔍 Active mode after setHighRefreshRate: ${activeMode.refreshRate}Hz (ID: ${activeMode.id})');
        
        if (activeMode.refreshRate > 60) {
          _lastConfigurationSuccess = true;
          _lastConfigurationError = null;
          _log('🎉 SUCCESS: High refresh rate active at ${activeMode.refreshRate}Hz');
          return true;
        } else {
          _log('⚠️ setHighRefreshRate() did not activate high refresh rate');
        }
      } catch (e) {
        _log('❌ setHighRefreshRate() failed: $e');
      }

      // Method 2: Try manual optimal display mode selection
      _log('🔧 Trying manual optimal display mode selection...');
      
      try {
        final modes = await FlutterDisplayMode.supported;
        _log('📋 Available display modes:');
        for (final mode in modes) {
          _log('   - ${mode.refreshRate}Hz (${mode.width}x${mode.height}) ID: ${mode.id}');
        }
        
        // Find the highest refresh rate mode at current resolution
        final currentMode = await FlutterDisplayMode.active;
        final targetModes = modes.where((mode) => 
          mode.width == currentMode.width && 
          mode.height == currentMode.height &&
          mode.refreshRate > 60
        ).toList();
        
        if (targetModes.isNotEmpty) {
          // Sort by refresh rate and pick the highest
          targetModes.sort((a, b) => b.refreshRate.compareTo(a.refreshRate));
          final bestMode = targetModes.first;
          
          _log('🎯 Setting optimal mode: ${bestMode.refreshRate}Hz (ID: ${bestMode.id})');
          
          await FlutterDisplayMode.setPreferredMode(bestMode);
          await Future.delayed(const Duration(milliseconds: 300));
          
          final newActiveMode = await FlutterDisplayMode.active;
          _currentRefreshRate = newActiveMode.refreshRate;
          
          _log('🔍 Active mode after setPreferredMode: ${newActiveMode.refreshRate}Hz (ID: ${newActiveMode.id})');
          
          if (newActiveMode.refreshRate > 60) {
            _lastConfigurationSuccess = true;
            _lastConfigurationError = null;
            _log('🎉 SUCCESS: High refresh rate active at ${newActiveMode.refreshRate}Hz');
            return true;
          }
        } else {
          _log('❌ No high refresh rate modes found');
        }
      } catch (e) {
        _log('❌ Manual mode selection failed: $e');
      }

      // If we get here, both methods failed
      _lastConfigurationSuccess = false;
      _lastConfigurationError = 'All refresh rate configuration methods failed';
      _log('💥 FAILED: Could not activate high refresh rate');
      return false;

    } catch (e) {
      _lastConfigurationSuccess = false;
      _lastConfigurationError = e.toString();
      _log('💥 CRITICAL ERROR: $e');
      return false;
    }
  }

  /// Get comprehensive device display information
  Future<Map<String, dynamic>> getDeviceDisplayInfo() async {
    try {
      if (!Platform.isAndroid) {
        return {'error': 'Only supported on Android'};
      }

      final activeMode = await FlutterDisplayMode.active;
      final supportedModes = await FlutterDisplayMode.supported;

      return {
        'activeMode': {
          'refreshRate': activeMode.refreshRate,
          'width': activeMode.width,
          'height': activeMode.height,
          'id': activeMode.id,
        },
        'supportedModes': supportedModes.map((mode) => {
          'refreshRate': mode.refreshRate,
          'width': mode.width,
          'height': mode.height,
          'id': mode.id,
        }).toList(),
        'currentConfiguredRate': _currentRefreshRate,
        'lastConfigurationSuccess': _lastConfigurationSuccess,
        'lastConfigurationError': _lastConfigurationError,
      };
    } catch (e) {
      return {'error': e.toString()};
    }
  }

  /// Log messages with consistent formatting
  void _log(String message) {
    if (kDebugMode) {
      developer.log(message, name: _logTag);
      // Also print to console for easier debugging
      debugPrint('[$_logTag] $message');
    }
  }
}