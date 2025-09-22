import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Performance monitoring utility for development and debugging
class PerformanceMonitor {
  static final Map<String, int> _rebuildCounts = {};
  static final Map<String, DateTime> _lastRebuildTimes = {};
  static final Map<String, List<Duration>> _rebuildIntervals = {};

  /// Track widget rebuilds in debug mode
  static void trackRebuild(String widgetName) {
    if (!kDebugMode) return;

    final now = DateTime.now();
    _rebuildCounts[widgetName] = (_rebuildCounts[widgetName] ?? 0) + 1;

    final lastTime = _lastRebuildTimes[widgetName];
    if (lastTime != null) {
      final interval = now.difference(lastTime);
      _rebuildIntervals.putIfAbsent(widgetName, () => []).add(interval);

      // Log frequent rebuilds (more than once per 100ms)
      if (interval.inMilliseconds < 100) {
        debugPrint(
            '⚠️ Frequent rebuild: $widgetName (${interval.inMilliseconds}ms)');
      }
    }

    _lastRebuildTimes[widgetName] = now;

    // Log every 10th rebuild for monitoring
    if ((_rebuildCounts[widgetName]! % 10) == 0) {
      debugPrint(
          '📊 Rebuild count: $widgetName = ${_rebuildCounts[widgetName]}');
    }
  }

  /// Track expensive operations
  static Future<T> trackOperation<T>(
    String operationName,
    Future<T> Function() operation,
  ) async {
    if (!kDebugMode) return await operation();

    final stopwatch = Stopwatch()..start();
    try {
      final result = await operation();
      stopwatch.stop();

      final duration = stopwatch.elapsedMilliseconds;
      if (duration > 100) {
        debugPrint('⏱️ Slow operation: $operationName took ${duration}ms');
      }

      return result;
    } catch (e) {
      stopwatch.stop();
      debugPrint(
          '❌ Operation failed: $operationName (${stopwatch.elapsedMilliseconds}ms)');
      rethrow;
    }
  }

  /// Get rebuild statistics
  static Map<String, dynamic> getRebuildStats() {
    if (!kDebugMode) return {};

    return {
      'rebuildCounts': Map.from(_rebuildCounts),
      'averageIntervals': _rebuildIntervals.map(
        (key, intervals) => MapEntry(
          key,
          intervals.isEmpty
              ? 0
              : intervals.map((d) => d.inMilliseconds).reduce((a, b) => a + b) /
                  intervals.length,
        ),
      ),
    };
  }

  /// Clear all monitoring data
  static void clearStats() {
    _rebuildCounts.clear();
    _lastRebuildTimes.clear();
    _rebuildIntervals.clear();
  }

  /// Print performance summary
  static void printSummary() {
    if (!kDebugMode) return;

    debugPrint('\n📊 Performance Summary:');
    debugPrint('Total widgets monitored: ${_rebuildCounts.length}');

    final sortedWidgets = _rebuildCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    debugPrint('Top rebuilding widgets:');
    for (final entry in sortedWidgets.take(5)) {
      final avgInterval = _rebuildIntervals[entry.key]?.isEmpty ?? true
          ? 'N/A'
          : '${(_rebuildIntervals[entry.key]!.map((d) => d.inMilliseconds).reduce((a, b) => a + b) / _rebuildIntervals[entry.key]!.length).toStringAsFixed(1)}ms';
      debugPrint('  ${entry.key}: ${entry.value} rebuilds (avg: $avgInterval)');
    }
    debugPrint('');
  }
}

/// Mixin for widgets to automatically track rebuilds
mixin PerformanceTrackingMixin<T extends StatefulWidget> on State<T> {
  @override
  Widget build(BuildContext context) {
    PerformanceMonitor.trackRebuild(widget.runtimeType.toString());
    return buildWithTracking(context);
  }

  /// Override this instead of build() when using the mixin
  Widget buildWithTracking(BuildContext context);
}

/// Widget wrapper for tracking rebuilds of StatelessWidgets
class PerformanceTrackedWidget extends StatelessWidget {
  final Widget child;
  final String? name;

  const PerformanceTrackedWidget({
    super.key,
    required this.child,
    this.name,
  });

  @override
  Widget build(BuildContext context) {
    PerformanceMonitor.trackRebuild(name ?? child.runtimeType.toString());
    return child;
  }
}

/// Extension for easy performance tracking
extension PerformanceTrackingExtension on Widget {
  Widget trackPerformance([String? name]) {
    return PerformanceTrackedWidget(
      name: name,
      child: this,
    );
  }
}
