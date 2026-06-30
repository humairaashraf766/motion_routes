<div align="center">

# motion_routes

[![pub.dev](https://img.shields.io/pub/v/motion_routes.svg)](https://pub.dev/packages/motion_routes)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-%3E%3D3.0.0-blue)](https://flutter.dev)

Smooth, customizable page transitions for Flutter — pure Dart, zero native code.

</div>

---

## Transitions

| | Class | Description |
|--|-------|-------------|
| 🌫️ | `FadeRoute` | Crossfade between pages |
| ➡️ | `SlideRoute` | Slide in from any edge (↑ ↓ ← →) |
| 🔍 | `ScaleRoute` | Zoom in from a configurable anchor |
| 🎲 | `CubeRoute` | 3-D cube flip (horizontal or vertical) |

---

## Installation

```yaml
dependencies:
  motion_routes: ^1.0.0
```

```dart
import 'package:motion_routes/motion_routes.dart';
```

---

## Usage

### BuildContext extensions *(simplest)*

```dart
// Fade
context.pushFade(const ProfilePage());

// Slide — pick any direction
context.pushSlide(const SettingsPage(), direction: SlideDirection.bottomToTop);

// Scale — zoom in from an anchor point
context.pushScale(const DetailPage(), alignment: Alignment.center);

// Cube — 3-D flip
context.pushCube(const NextPage(), axis: CubeAxis.vertical);
```

Every method accepts optional `duration` and `curve`:

```dart
context.pushFade(
  const OnboardingPage(),
  duration: const Duration(milliseconds: 500),
  curve: Curves.easeOut,
);
```

---

### MotionRoute factory *(when you need a Route object)*

```dart
Navigator.of(context).push(MotionRoute.fade(page: const ProfilePage()));

Navigator.of(context).push(
  MotionRoute.slide(
    page: const SettingsPage(),
    direction: SlideDirection.leftToRight,
  ),
);

Navigator.of(context).push(MotionRoute.scale(page: const DetailPage()));

Navigator.of(context).push(
  MotionRoute.cube(page: const NextPage(), axis: CubeAxis.horizontal),
);
```

---

### Direct route classes *(full control)*

```dart
Navigator.of(context).push(
  SlideRoute(
    page: const SettingsPage(),
    direction: SlideDirection.bottomToTop,
    duration: const Duration(milliseconds: 400),
    curve: Curves.easeOutCubic,
    settings: const RouteSettings(name: '/settings'),
  ),
);
```

All four route classes share the same parameter signature:

| Parameter | Type | Default |
|-----------|------|---------|
| `page` | `Widget` | **required** |
| `duration` | `Duration` | `350ms` (`500ms` for Cube) |
| `curve` | `Curve` | `Curves.easeInOut` |
| `settings` | `RouteSettings?` | `null` |

`SlideRoute` adds `direction` (`SlideDirection`), `ScaleRoute` adds `alignment` (`Alignment`), and `CubeRoute` adds `axis` (`CubeAxis`).

---

## Enums

```dart
// SlideDirection
SlideDirection.rightToLeft   // default — platform-style push
SlideDirection.leftToRight
SlideDirection.bottomToTop   // modal-style
SlideDirection.topToBottom

// CubeAxis
CubeAxis.vertical            // default — left/right flip
CubeAxis.horizontal          // top/bottom flip
```

---

## Example app

```sh
cd example && flutter run
```

---

## License

MIT — see [LICENSE](LICENSE).
