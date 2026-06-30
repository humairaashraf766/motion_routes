import 'package:flutter/material.dart';

/// The rotation axis for [CubeRoute].
enum CubeAxis {
  /// Rotates around the vertical axis (horizontal swipe feel).
  vertical,

  /// Rotates around the horizontal axis (vertical swipe feel).
  horizontal,
}

/// A page route that animates both pages as faces of a rotating cube.
///
/// The outgoing page rotates away while the incoming page rotates in,
/// producing a 3-D cube flip effect using only Flutter's built-in APIs.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(CubeRoute(page: const NextPage()));
/// ```
class CubeRoute<T> extends PageRouteBuilder<T> {
  /// The widget to display as the destination page.
  final Widget page;

  /// The axis around which the cube rotates.
  final CubeAxis axis;

  /// Creates a [CubeRoute].
  ///
  /// [duration] defaults to 500ms. [curve] defaults to [Curves.easeInOut].
  CubeRoute({
    required this.page,
    this.axis = CubeAxis.vertical,
    super.settings,
    Duration duration = const Duration(milliseconds: 500),
    Curve curve = Curves.easeInOut,
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder: (_, __, ___) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(parent: animation, curve: curve);
            final secondaryCurved =
                CurvedAnimation(parent: secondaryAnimation, curve: curve);
            return _CubeTransition(
              animation: curved,
              secondaryAnimation: secondaryCurved,
              axis: axis,
              child: child,
            );
          },
        );
}

class _CubeTransition extends AnimatedWidget {
  const _CubeTransition({
    required Animation<double> animation,
    required this.secondaryAnimation,
    required this.axis,
    required this.child,
  }) : super(listenable: animation);

  final Animation<double> secondaryAnimation;
  final CubeAxis axis;
  final Widget child;

  Animation<double> get animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    // Outgoing page rotates from 0 → -90°
    final exitAngle = secondaryAnimation.value * -_halfPi;
    // Incoming page rotates from 90° → 0°
    final enterAngle = (1.0 - animation.value) * _halfPi;

    final isExiting = secondaryAnimation.value > 0;
    final angle = isExiting ? exitAngle : enterAngle;

    final isHorizontal = axis == CubeAxis.vertical;

    return Transform(
      alignment: isHorizontal ? Alignment.centerRight : Alignment.bottomCenter,
      transform: isHorizontal
          ? (Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle))
          : (Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(angle)),
      child: child,
    );
  }

  static const double _halfPi = 1.5707963267948966; // pi / 2
}
