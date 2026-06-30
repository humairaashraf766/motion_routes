import 'package:flutter/material.dart';

/// A page route that transitions the incoming page in with a fade animation.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(FadeRoute(page: const NextPage()));
/// ```
class FadeRoute<T> extends PageRouteBuilder<T> {
  /// The widget to display as the destination page.
  final Widget page;

  /// Creates a [FadeRoute].
  ///
  /// [duration] defaults to 350ms. [curve] defaults to [Curves.easeInOut].
  FadeRoute({
    required this.page,
    super.settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder: (_, __, ___) => page,
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: CurvedAnimation(parent: animation, curve: curve),
              child: child,
            );
          },
        );
}
