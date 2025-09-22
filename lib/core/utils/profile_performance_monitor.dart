import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Performance monitoring utility for profile screens
class ProfilePerformanceMonitor {
  static final Map<String, Stopwatch> _timers = {};
  static final Map<String, List<int>> _metrics = {};
  static bool _isEnabled = kDebugMode;

  /// Enable or disable performance monitoring
  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  /// Start timing an operation
  static void startTimer(String operation) {
    if (!_isEnabled) return;

    _timers[operation] = Stopwatch()..start();
  }

  /// Stop timing an operation and record the result
  static void stopTimer(String operation) {
    if (!_isEnabled) return;

    final timer = _timers[operation];
    if (timer != null) {
      timer.stop();
      final duration = timer.elapsedMilliseconds;

      _metrics[operation] ??= [];
      _metrics[operation]!.add(duration);

      // Log if operation takes too long
      if (duration > 100) {
        developer.log(
          'Slow operation detected: $operation took ${duration}ms',
          name: 'ProfilePerformance',
        );
      }

      _timers.remove(operation);
    }
  }

  /// Measure frame rendering performance
  static void measureFramePerformance(String screenName) {
    if (!_isEnabled) return;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      final frameTime = SchedulerBinding.instance.currentFrameTimeStamp;
      developer.log(
        'Frame rendered for $screenName at ${frameTime.inMilliseconds}ms',
        name: 'ProfilePerformance',
      );
    });
  }

  /// Monitor memory usage for form controllers
  static void monitorFormControllers(String screenName, int controllerCount) {
    if (!_isEnabled) return;

    developer.log(
      '$screenName: Managing $controllerCount form controllers',
      name: 'ProfilePerformance',
    );
  }

  /// Monitor SharedPreferences operations
  static void monitorPreferencesOperation(String operation, String key) {
    if (!_isEnabled) return;

    developer.log(
      'SharedPreferences $operation: $key',
      name: 'ProfilePerformance',
    );
  }

  /// Get performance metrics for an operation
  static List<int>? getMetrics(String operation) {
    return _metrics[operation];
  }

  /// Get average performance for an operation
  static double? getAveragePerformance(String operation) {
    final metrics = _metrics[operation];
    if (metrics == null || metrics.isEmpty) return null;

    return metrics.reduce((a, b) => a + b) / metrics.length;
  }

  /// Clear all metrics
  static void clearMetrics() {
    _metrics.clear();
    _timers.clear();
  }

  /// Generate performance report
  static String generateReport() {
    if (!_isEnabled) return 'Performance monitoring disabled';

    final buffer = StringBuffer();
    buffer.writeln('Profile Performance Report:');
    buffer.writeln('=' * 40);

    for (final entry in _metrics.entries) {
      final operation = entry.key;
      final metrics = entry.value;

      if (metrics.isNotEmpty) {
        final average = metrics.reduce((a, b) => a + b) / metrics.length;
        final min = metrics.reduce((a, b) => a < b ? a : b);
        final max = metrics.reduce((a, b) => a > b ? a : b);

        buffer.writeln('$operation:');
        buffer.writeln('  Average: ${average.toStringAsFixed(2)}ms');
        buffer.writeln('  Min: ${min}ms');
        buffer.writeln('  Max: ${max}ms');
        buffer.writeln('  Samples: ${metrics.length}');
        buffer.writeln();
      }
    }

    return buffer.toString();
  }

  /// Monitor widget rebuild performance
  static void monitorRebuild(String widgetName) {
    if (!_isEnabled) return;

    developer.log(
      'Widget rebuild: $widgetName',
      name: 'ProfilePerformance',
    );
  }

  /// Monitor animation performance
  static void monitorAnimation(String animationName, Duration duration) {
    if (!_isEnabled) return;

    developer.log(
      'Animation $animationName: ${duration.inMilliseconds}ms',
      name: 'ProfilePerformance',
    );
  }

  /// Monitor validation performance
  static void monitorValidation(String fieldName, int validationTimeMs) {
    if (!_isEnabled) return;

    if (validationTimeMs > 50) {
      developer.log(
        'Slow validation detected: $fieldName took ${validationTimeMs}ms',
        name: 'ProfilePerformance',
      );
    }
  }

  /// Wrapper for measuring any operation
  static T measureOperation<T>(String operationName, T Function() operation) {
    if (!_isEnabled) return operation();

    startTimer(operationName);
    try {
      return operation();
    } finally {
      stopTimer(operationName);
    }
  }

  /// Async wrapper for measuring operations
  static Future<T> measureAsyncOperation<T>(
    String operationName,
    Future<T> Function() operation,
  ) async {
    if (!_isEnabled) return await operation();

    startTimer(operationName);
    try {
      return await operation();
    } finally {
      stopTimer(operationName);
    }
  }
}
