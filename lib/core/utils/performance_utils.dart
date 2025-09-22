// lib/core/utils/performance_utils.dart

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PerformanceUtils {
  // Optimized image cache configuration
  static void configureImageCache() {
    PaintingBinding.instance.imageCache.maximumSize = 1000;
    PaintingBinding.instance.imageCache.maximumSizeBytes =
        50 * 1024 * 1024; // 50MB
  }

  // Optimized CachedNetworkImage widget with better error handling
  static Widget optimizedCachedImage({
    required String imageUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) =>
          placeholder ??
          Container(
            color: Colors.grey.shade200,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
      errorWidget: (context, url, error) =>
          errorWidget ??
          Container(
            color: Colors.grey.shade200,
            child: const Icon(Icons.error, color: Colors.grey),
          ),
      memCacheWidth: width?.toInt(),
      memCacheHeight: height?.toInt(),
      fadeInDuration: const Duration(milliseconds: 200),
      fadeOutDuration: const Duration(milliseconds: 200),
    );
  }

  // Optimized ListView.builder configuration
  static const double defaultItemExtent = 80.0;
  static const double defaultCacheExtent = 500.0;

  static const ScrollPhysics optimizedScrollPhysics = ClampingScrollPhysics(
    parent: AlwaysScrollableScrollPhysics(),
  );

  // Performance monitoring utilities
  static void logPerformance(String operation, {String? details}) {
    if (kDebugMode) {
      print('Performance: $operation${details != null ? ' - $details' : ''}');
    }
  }
}
