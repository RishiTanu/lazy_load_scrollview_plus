import 'package:flutter/widgets.dart';

/// Small helpers to read the scroll position.
extension ScrollMetricsUtils on ScrollMetrics {
  /// Whether [threshold] pixels or less are left before the end.
  bool isNearEnd(double threshold) {
    // extentAfter is never negative, even when a fast iOS scroll bounces
    // past the end. So a fast scroll is not missed.
    return extentAfter <= threshold;
  }
}
