import 'package:flutter/material.dart';

/// A page route that scales the incoming page from a configurable alignment.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(ScaleRoute(page: const NextPage()));
/// ```
class ScaleRoute<T> extends PageRouteBuilder<T> {
  /// The widget to display as the destination page.
  final Widget page;

  /// The alignment from which the scale animation originates.
  final Alignment alignment;

  /// Creates a [ScaleRoute].
  ///
  /// [duration] defaults to 350ms. [curve] defaults to [Curves.easeInOut].
  /// [alignment] defaults to [Alignment.center].
  ScaleRoute({
    required this.page,
    this.alignment = Alignment.center,
    super.settings,
    Duration duration = const Duration(milliseconds: 350),
    Curve curve = Curves.easeInOut,
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder: (_, __, ___) => page,
          transitionsBuilder: (_, animation, __, child) {
            final curved = CurvedAnimation(parent: animation, curve: curve);
            return ScaleTransition(
              scale: curved,
              alignment: alignment,
              child: FadeTransition(
                opacity: curved,
                child: child,
              ),
            );
          },
        );
}
