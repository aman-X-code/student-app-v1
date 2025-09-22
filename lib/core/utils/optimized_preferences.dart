import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Optimized SharedPreferences utility that avoids blocking the UI thread
class OptimizedPreferences {
  static SharedPreferences? _instance;
  static final Map<String, dynamic> _cache = {};
  static Timer? _batchSaveTimer;
  static final Map<String, dynamic> _pendingWrites = {};

  /// Initialize SharedPreferences instance
  static Future<void> initialize() async {
    _instance ??= await SharedPreferences.getInstance();

    // Load frequently accessed keys into cache
    await _preloadCache();
  }

  /// Preload frequently accessed keys into memory cache
  static Future<void> _preloadCache() async {
    if (_instance == null) return;

    final keys = _instance!.getKeys();
    for (final key in keys) {
      if (_isFrequentlyAccessedKey(key)) {
        final value = _instance!.get(key);
        if (value != null) {
          _cache[key] = value;
        }
      }
    }
  }

  /// Check if a key is frequently accessed (profile, settings, etc.)
  static bool _isFrequentlyAccessedKey(String key) {
    return key.contains('profile') ||
        key.contains('notification') ||
        key.contains('privacy') ||
        key.contains('theme') ||
        key.contains('account');
  }

  /// Get string value with cache optimization
  static String? getString(String key) {
    // Try cache first for frequently accessed keys
    if (_cache.containsKey(key)) {
      return _cache[key] as String?;
    }

    // Fallback to SharedPreferences
    return _instance?.getString(key);
  }

  /// Set string value with batched writes to avoid UI blocking
  static Future<bool> setString(String key, String value) async {
    if (_instance == null) {
      await initialize();
    }

    // Update cache immediately for responsive UI
    _cache[key] = value;

    // Add to pending writes for batched operation
    _pendingWrites[key] = value;

    // Schedule batched write
    _scheduleBatchWrite();

    return true;
  }

  /// Get bool value with cache optimization
  static bool? getBool(String key) {
    // Try cache first
    if (_cache.containsKey(key)) {
      return _cache[key] as bool?;
    }

    return _instance?.getBool(key);
  }

  /// Set bool value with batched writes
  static Future<bool> setBool(String key, bool value) async {
    if (_instance == null) {
      await initialize();
    }

    // Update cache immediately
    _cache[key] = value;

    // Add to pending writes
    _pendingWrites[key] = value;

    // Schedule batched write
    _scheduleBatchWrite();

    return true;
  }

  /// Get int value with cache optimization
  static int? getInt(String key) {
    if (_cache.containsKey(key)) {
      return _cache[key] as int?;
    }

    return _instance?.getInt(key);
  }

  /// Set int value with batched writes
  static Future<bool> setInt(String key, int value) async {
    if (_instance == null) {
      await initialize();
    }

    _cache[key] = value;
    _pendingWrites[key] = value;
    _scheduleBatchWrite();

    return true;
  }

  /// Remove key with immediate cache update
  static Future<bool> remove(String key) async {
    if (_instance == null) {
      await initialize();
    }

    // Remove from cache immediately
    _cache.remove(key);

    // Mark for removal in batch operation
    _pendingWrites[key] = null;
    _scheduleBatchWrite();

    return true;
  }

  /// Schedule batched write operation to avoid frequent disk I/O
  static void _scheduleBatchWrite() {
    _batchSaveTimer?.cancel();

    _batchSaveTimer = Timer(const Duration(milliseconds: 500), () {
      _executeBatchWrite();
    });
  }

  /// Execute batched write operations
  static Future<void> _executeBatchWrite() async {
    if (_instance == null || _pendingWrites.isEmpty) return;

    try {
      // Process all pending writes in a batch
      for (final entry in _pendingWrites.entries) {
        final key = entry.key;
        final value = entry.value;

        if (value == null) {
          // Remove operation
          await _instance!.remove(key);
        } else if (value is String) {
          await _instance!.setString(key, value);
        } else if (value is bool) {
          await _instance!.setBool(key, value);
        } else if (value is int) {
          await _instance!.setInt(key, value);
        } else if (value is double) {
          await _instance!.setDouble(key, value);
        }
      }

      // Clear pending writes after successful batch operation
      _pendingWrites.clear();
    } catch (e) {
      // Log error but don't throw to avoid breaking the app
      debugPrint('OptimizedPreferences batch write error: $e');
    }
  }

  /// Force immediate write of all pending operations
  static Future<void> flush() async {
    _batchSaveTimer?.cancel();
    await _executeBatchWrite();
  }

  /// Clear all cached data (useful for logout)
  static Future<void> clearCache() async {
    _cache.clear();
    _pendingWrites.clear();
    _batchSaveTimer?.cancel();
  }

  /// Get all keys
  static Set<String> getKeys() {
    return _instance?.getKeys() ?? {};
  }

  /// Check if key exists
  static bool containsKey(String key) {
    return _cache.containsKey(key) || (_instance?.containsKey(key) ?? false);
  }

  /// Reload cache from disk (useful after account switching)
  static Future<void> reloadCache() async {
    _cache.clear();
    await _preloadCache();
  }
}
