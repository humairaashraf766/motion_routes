import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motion_routes/motion_routes.dart';

// ---------------------------------------------------------------------------
// Shared helpers
// ---------------------------------------------------------------------------

Widget _page(String label, Color color) => Scaffold(
      backgroundColor: color,
      body: Center(child: Text(label)),
    );

Widget _app(Widget home) => MaterialApp(home: home);

class _NavHome extends StatelessWidget {
  const _NavHome({required this.buildRoute});
  final Route<void> Function(BuildContext) buildRoute;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ElevatedButton(
        key: const Key('nav'),
        onPressed: () => Navigator.of(context).push(buildRoute(context)),
        child: const Text('go'),
      ),
    );
  }
}

void main() {
  // -------------------------------------------------------------------------
  // FadeRoute
  // -------------------------------------------------------------------------

  group('FadeRoute', () {
    testWidgets('renders destination after animation', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) => FadeRoute(page: _page('Fade dest', Colors.blue)),
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Fade dest'), findsOneWidget);
    });

    test('accepts custom duration', () {
      final r = FadeRoute<void>(
        page: const SizedBox(),
        duration: const Duration(milliseconds: 800),
        curve: Curves.bounceIn,
      );
      expect(r.transitionDuration, const Duration(milliseconds: 800));
      expect(r.reverseTransitionDuration, const Duration(milliseconds: 800));
    });
  });

  // -------------------------------------------------------------------------
  // SlideRoute
  // -------------------------------------------------------------------------

  group('SlideRoute', () {
    for (final dir in SlideDirection.values) {
      testWidgets('renders destination — direction $dir', (tester) async {
        await tester.pumpWidget(_app(_NavHome(
          buildRoute: (_) => SlideRoute(
            page: _page('Slide $dir', Colors.green),
            direction: dir,
          ),
        )));
        await tester.tap(find.byKey(const Key('nav')));
        await tester.pumpAndSettle();
        expect(find.text('Slide $dir'), findsOneWidget);
      });
    }

    test('default duration is 350 ms', () {
      final r = SlideRoute<void>(page: const SizedBox());
      expect(r.transitionDuration, const Duration(milliseconds: 350));
    });
  });

  // -------------------------------------------------------------------------
  // ScaleRoute
  // -------------------------------------------------------------------------

  group('ScaleRoute', () {
    testWidgets('renders destination after animation', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) => ScaleRoute(page: _page('Scale dest', Colors.red)),
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Scale dest'), findsOneWidget);
    });

    test('accepts custom alignment', () {
      final r = ScaleRoute<void>(
        page: const SizedBox(),
        alignment: Alignment.bottomLeft,
      );
      expect(r.transitionDuration, const Duration(milliseconds: 350));
    });
  });

  // -------------------------------------------------------------------------
  // CubeRoute
  // -------------------------------------------------------------------------

  group('CubeRoute', () {
    for (final axis in CubeAxis.values) {
      testWidgets('renders destination — axis $axis', (tester) async {
        await tester.pumpWidget(_app(_NavHome(
          buildRoute: (_) => CubeRoute(
            page: _page('Cube $axis', Colors.orange),
            axis: axis,
          ),
        )));
        await tester.tap(find.byKey(const Key('nav')));
        await tester.pumpAndSettle();
        expect(find.text('Cube $axis'), findsOneWidget);
      });
    }

    test('default duration is 500 ms', () {
      final r = CubeRoute<void>(page: const SizedBox());
      expect(r.transitionDuration, const Duration(milliseconds: 500));
    });
  });

  // -------------------------------------------------------------------------
  // MotionRoute factory
  // -------------------------------------------------------------------------

  group('MotionRoute factory', () {
    testWidgets('fade() navigates correctly', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) =>
            MotionRoute.fade(page: _page('MR Fade', Colors.purple))
                as Route<void>,
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('MR Fade'), findsOneWidget);
    });

    testWidgets('slide() navigates correctly', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) => MotionRoute.slide(
          page: _page('MR Slide', Colors.teal),
          direction: SlideDirection.bottomToTop,
        ) as Route<void>,
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('MR Slide'), findsOneWidget);
    });

    testWidgets('scale() navigates correctly', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) =>
            MotionRoute.scale(page: _page('MR Scale', Colors.pink))
                as Route<void>,
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('MR Scale'), findsOneWidget);
    });

    testWidgets('cube() navigates correctly', (tester) async {
      await tester.pumpWidget(_app(_NavHome(
        buildRoute: (_) =>
            MotionRoute.cube(page: _page('MR Cube', Colors.deepOrange))
                as Route<void>,
      )));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('MR Cube'), findsOneWidget);
    });
  });

  // -------------------------------------------------------------------------
  // BuildContext extensions
  // -------------------------------------------------------------------------

  group('MotionRoutesExtension', () {
    testWidgets('pushFade navigates correctly', (tester) async {
      await tester.pumpWidget(_app(Builder(builder: (context) {
        return ElevatedButton(
          key: const Key('nav'),
          onPressed: () => context.pushFade(_page('Ext Fade', Colors.indigo)),
          child: const Text('go'),
        );
      })));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Ext Fade'), findsOneWidget);
    });

    testWidgets('pushSlide navigates correctly', (tester) async {
      await tester.pumpWidget(_app(Builder(builder: (context) {
        return ElevatedButton(
          key: const Key('nav'),
          onPressed: () => context.pushSlide(
            _page('Ext Slide', Colors.cyan),
            direction: SlideDirection.leftToRight,
          ),
          child: const Text('go'),
        );
      })));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Ext Slide'), findsOneWidget);
    });

    testWidgets('pushScale navigates correctly', (tester) async {
      await tester.pumpWidget(_app(Builder(builder: (context) {
        return ElevatedButton(
          key: const Key('nav'),
          onPressed: () =>
              context.pushScale(_page('Ext Scale', Colors.amber)),
          child: const Text('go'),
        );
      })));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Ext Scale'), findsOneWidget);
    });

    testWidgets('pushCube navigates correctly', (tester) async {
      await tester.pumpWidget(_app(Builder(builder: (context) {
        return ElevatedButton(
          key: const Key('nav'),
          onPressed: () =>
              context.pushCube(_page('Ext Cube', Colors.brown)),
          child: const Text('go'),
        );
      })));
      await tester.tap(find.byKey(const Key('nav')));
      await tester.pumpAndSettle();
      expect(find.text('Ext Cube'), findsOneWidget);
    });
  });
}
