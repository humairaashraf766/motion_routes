import 'package:flutter/material.dart';

import 'cube_route.dart';
import 'fade_route.dart';
import 'scale_route.dart';
import 'slide_route.dart';

/// Ergonomic [BuildContext] extensions that push motion routes without
/// importing individual route classes at the call site.
///
/// Example:
/// ```dart
/// // In any widget with a BuildContext:
/// context.pushFade(const DetailPage());
/// context.pushSlide(const DetailPage(), direction: SlideDirection.bottomToTop);
/// context.pushScale(const DetailPage());
/// context.pushCube(const DetailPage());
/// ```
extension MotionRoutesExtension on BuildContext {
  NavigatorState get _navigator => Navigator.of(this);

  /// Pushes [page] using a [FadeRoute].
  ///
  /// Returns the result value pushed when the pushed route is popped.
  Future<T?> pushFade<T>(
    Widget page, {
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.push<T>(
        FadeRoute<T>(
          page: page,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
      );

  /// Pushes [page] using a [SlideRoute].
  ///
  /// [direction] defaults to [SlideDirection.rightToLeft].
  Future<T?> pushSlide<T>(
    Widget page, {
    SlideDirection direction = SlideDirection.rightToLeft,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.push<T>(
        SlideRoute<T>(
          page: page,
          direction: direction,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
      );

  /// Pushes [page] using a [ScaleRoute].
  ///
  /// [alignment] defaults to [Alignment.center].
  Future<T?> pushScale<T>(
    Widget page, {
    Alignment alignment = Alignment.center,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.push<T>(
        ScaleRoute<T>(
          page: page,
          alignment: alignment,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
      );

  /// Pushes [page] using a [CubeRoute].
  ///
  /// [axis] defaults to [CubeAxis.vertical].
  Future<T?> pushCube<T>(
    Widget page, {
    CubeAxis axis = CubeAxis.vertical,
    Duration duration = const Duration(milliseconds: 500),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.push<T>(
        CubeRoute<T>(
          page: page,
          axis: axis,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
      );

  /// Replaces the current route with [page] using a [FadeRoute].
  Future<T?> pushReplacementFade<T, TO>(
    Widget page, {
    TO? result,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.pushReplacement<T, TO>(
        FadeRoute<T>(
          page: page,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
        result: result,
      );

  /// Replaces the current route with [page] using a [SlideRoute].
  Future<T?> pushReplacementSlide<T, TO>(
    Widget page, {
    SlideDirection direction = SlideDirection.rightToLeft,
    TO? result,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
    RouteSettings? settings,
  }) =>
      _navigator.pushReplacement<T, TO>(
        SlideRoute<T>(
          page: page,
          direction: direction,
          duration: duration,
          curve: curve,
          settings: settings,
        ),
        result: result,
      );
}
