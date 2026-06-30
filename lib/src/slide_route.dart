import 'package:flutter/material.dart';

/// Direction from which the new page slides in.
enum SlideDirection {
  /// Page enters from the right (default, mimics platform push).
  rightToLeft,

  /// Page enters from the left.
  leftToRight,

  /// Page enters from the bottom.
  bottomToTop,

  /// Page enters from the top.
  topToBottom,
}

/// A page route that slides the incoming page from a configurable direction.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(
///   SlideRoute(page: const NextPage(), direction: SlideDirection.bottomToTop),
/// );
/// ```
class SlideRoute<T> extends PageRouteBuilder<T> {
  /// The widget to display as the destination page.
  final Widget page;

  /// The direction from which the page slides in.
  final SlideDirection direction;

  /// Creates a [SlideRoute].
  ///
  /// [duration] defaults to 350ms. [curve] defaults to [Curves.easeInOut].
  SlideRoute({
    required this.page,
    this.direction = SlideDirection.rightToLeft,
    super.settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder: (_, __, ___) => page,
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: _beginOffset(direction),
                end: Offset.zero,
              ).animate(CurvedAnimation(parent: animation, curve: curve)),
              child: child,
            );
          },
        );

  static Offset _beginOffset(SlideDirection direction) {
    switch (direction) {
      case SlideDirection.rightToLeft:
        return const Offset(1.0, 0.0);
      case SlideDirection.leftToRight:
        return const Offset(-1.0, 0.0);
      case SlideDirection.bottomToTop:
        return const Offset(0.0, 1.0);
      case SlideDirection.topToBottom:
        return const Offset(0.0, -1.0);
    }
  }
}
