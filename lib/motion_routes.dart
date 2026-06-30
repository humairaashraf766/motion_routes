/// motion_routes — smooth, customizable page transitions for Flutter.
///
/// Provides four ready-to-use animated route types:
/// - [FadeRoute] — crossfade transition
/// - [SlideRoute] — directional slide transition (all four directions)
/// - [ScaleRoute] — scale-in transition with configurable alignment
/// - [CubeRoute] — 3-D cube flip transition
///
/// Use via [MotionRoute] factory helpers or the [MotionRoutesExtension]
/// convenience methods on [BuildContext].
///
/// ```dart
/// // Factory helper
/// Navigator.of(context).push(MotionRoute.fade(page: const NextPage()));
///
/// // BuildContext extension
/// context.pushSlide(const NextPage(), direction: SlideDirection.bottomToTop);
/// ```
library;

export 'src/cube_route.dart' show CubeAxis, CubeRoute;
export 'src/fade_route.dart' show FadeRoute;
export 'src/motion_route.dart' show MotionRoute;
export 'src/motion_routes_extensions.dart' show MotionRoutesExtension;
export 'src/scale_route.dart' show ScaleRoute;
export 'src/slide_route.dart' show SlideDirection, SlideRoute;
