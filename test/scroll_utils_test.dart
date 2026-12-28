import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lazy_load_scrollview_plus/src/scroll_utils.dart';

// A list that can scroll 1000 pixels.
ScrollMetrics metricsAt(double pixels) {
  return FixedScrollMetrics(
    minScrollExtent: 0,
    maxScrollExtent: 1000,
    pixels: pixels,
    viewportDimension: 600,
    axisDirection: AxisDirection.down,
    devicePixelRatio: 1,
  );
}

void main() {
  test('isNearEnd is true only close to the end', () {
    expect(metricsAt(0).isNearEnd(200), isFalse);
    expect(metricsAt(799).isNearEnd(200), isFalse);
    expect(metricsAt(800).isNearEnd(200), isTrue);
  });

  test('isNearEnd is true when iOS bounces past the end', () {
    expect(metricsAt(1050).isNearEnd(200), isTrue);
  });
}
