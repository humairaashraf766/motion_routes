## 1.0.0

- Initial release.
- Added `FadeRoute` — crossfade transition with configurable duration and curve.
- Added `SlideRoute` — directional slide transition (rightToLeft, leftToRight, bottomToTop, topToBottom).
- Added `ScaleRoute` — scale-in transition with configurable alignment origin.
- Added `CubeRoute` — 3-D cube flip transition with vertical and horizontal axis options.
- Added `MotionRoute` factory helper class with named constructors for all route types.
- Added `MotionRoutesExtension` on `BuildContext` with `pushFade`, `pushSlide`, `pushScale`, `pushCube`, `pushReplacementFade`, and `pushReplacementSlide`.
