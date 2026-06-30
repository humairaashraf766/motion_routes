import 'package:flutter/material.dart';

import 'cube_route.dart';
import 'fade_route.dart';
import 'scale_route.dart';
import 'slide_route.dart';

/// A convenience helper that creates any [motion_routes] transition via
/// named constructors — useful when you prefer a factory pattern over
/// constructing the individual route classes directly.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(MotionRoute.fade(page: const NextPage()));
/// Navigator.of(context).push(MotionRoute.slide(page: const NextPage()));
/// Navigator.of(context).push(MotionRoute.scale(page: const NextPage()));
/// Navigator.of(context).push(MotionRoute.cube(page: const NextPage()));
/// ```
class MotionRoute {
  MotionRoute._();

  /// Returns a [FadeRoute] for [page].
  static Route<T> fade<T>({
    required Widget page,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) =>
      FadeRoute<T>(
        page: page,
        settings: settings,
        duration: duration,
        curve: curve,
      );

  /// Returns a [SlideRoute] for [page].
  ///
  /// [direction] defaults to [SlideDirection.rightToLeft].
  static Route<T> slide<T>({
    required Widget page,
    SlideDirection direction = SlideDirection.rightToLeft,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) =>
      SlideRoute<T>(
        page: page,
        direction: direction,
        settings: settings,
        duration: duration,
        curve: curve,
      );

  /// Returns a [ScaleRoute] for [page].
  ///
  /// [alignment] defaults to [Alignment.center].
  static Route<T> scale<T>({
    required Widget page,
    Alignment alignment = Alignment.center,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) =>
      ScaleRoute<T>(
        page: page,
        alignment: alignment,
        settings: settings,
        duration: duration,
        curve: curve,
      );

  /// Returns a [CubeRoute] for [page].
  ///
  /// [axis] defaults to [CubeAxis.vertical].
  static Route<T> cube<T>({
    required Widget page,
    CubeAxis axis = CubeAxis.vertical,
    RouteSettings? settings,
    Duration duration = const Duration(milliseconds: 500),
    Curve curve = Curves.easeInOut,
  }) =>
      CubeRoute<T>(
        page: page,
        axis: axis,
        settings: settings,
        duration: duration,
        curve: curve,
      );
}
