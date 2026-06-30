import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() => runApp(const MotionRoutesExampleApp());

class MotionRoutesExampleApp extends StatelessWidget {
  const MotionRoutesExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'motion_routes demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF6C63FF),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
