import 'package:flutter/material.dart';
import 'package:motion_routes/motion_routes.dart';

import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('motion_routes demo'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          const _SectionHeader('Fade'),
          _TransitionTile(
            label: 'FadeRoute — default (350 ms, easeInOut)',
            color: const Color(0xFF6C63FF),
            icon: Icons.blur_on_rounded,
            onTap: () => context.pushFade(
              const DetailPage(
                title: 'Fade',
                color: Color(0xFF6C63FF),
                icon: Icons.blur_on_rounded,
              ),
            ),
          ),
          _TransitionTile(
            label: 'FadeRoute — slow (700 ms, linear)',
            color: const Color(0xFF9C59B6),
            icon: Icons.blur_on_rounded,
            onTap: () => context.pushFade(
              const DetailPage(
                title: 'Fade — slow',
                color: Color(0xFF9C59B6),
                icon: Icons.blur_on_rounded,
              ),
              duration: const Duration(milliseconds: 700),
              curve: Curves.linear,
            ),
          ),
          const SizedBox(height: 16),
          const _SectionHeader('Slide'),
          _TransitionTile(
            label: 'SlideRoute — right to left (default)',
            color: const Color(0xFF0099cc),
            icon: Icons.arrow_forward_rounded,
            onTap: () => context.pushSlide(
              const DetailPage(
                title: 'Slide ← right',
                color: Color(0xFF0099cc),
                icon: Icons.arrow_forward_rounded,
              ),
            ),
          ),
          _TransitionTile(
            label: 'SlideRoute — left to right',
            color: const Color(0xFF00b3a4),
            icon: Icons.arrow_back_rounded,
            onTap: () => context.pushSlide(
              const DetailPage(
                title: 'Slide → left',
                color: Color(0xFF00b3a4),
                icon: Icons.arrow_back_rounded,
              ),
              direction: SlideDirection.leftToRight,
            ),
          ),
          _TransitionTile(
            label: 'SlideRoute — bottom to top',
            color: const Color(0xFF1abc9c),
            icon: Icons.arrow_upward_rounded,
            onTap: () => context.pushSlide(
              const DetailPage(
                title: 'Slide ↑ bottom',
                color: Color(0xFF1abc9c),
                icon: Icons.arrow_upward_rounded,
              ),
              direction: SlideDirection.bottomToTop,
            ),
          ),
          _TransitionTile(
            label: 'SlideRoute — top to bottom',
            color: const Color(0xFF16a085),
            icon: Icons.arrow_downward_rounded,
            onTap: () => context.pushSlide(
              const DetailPage(
                title: 'Slide ↓ top',
                color: Color(0xFF16a085),
                icon: Icons.arrow_downward_rounded,
              ),
              direction: SlideDirection.topToBottom,
            ),
          ),
          const SizedBox(height: 16),
          const _SectionHeader('Scale'),
          _TransitionTile(
            label: 'ScaleRoute — center (default)',
            color: const Color(0xFFe74c3c),
            icon: Icons.zoom_in_rounded,
            onTap: () => context.pushScale(
              const DetailPage(
                title: 'Scale',
                color: Color(0xFFe74c3c),
                icon: Icons.zoom_in_rounded,
              ),
            ),
          ),
          _TransitionTile(
            label: 'ScaleRoute — bottom center (modal feel)',
            color: const Color(0xFFc0392b),
            icon: Icons.zoom_in_map_rounded,
            onTap: () => context.pushScale(
              const DetailPage(
                title: 'Scale — bottom',
                color: Color(0xFFc0392b),
                icon: Icons.zoom_in_map_rounded,
              ),
              alignment: Alignment.bottomCenter,
            ),
          ),
          const SizedBox(height: 16),
          const _SectionHeader('Cube'),
          _TransitionTile(
            label: 'CubeRoute — vertical axis (horizontal flip)',
            color: const Color(0xFFe67e22),
            icon: Icons.view_in_ar_rounded,
            onTap: () => context.pushCube(
              const DetailPage(
                title: 'Cube — vertical',
                color: Color(0xFFe67e22),
                icon: Icons.view_in_ar_rounded,
              ),
            ),
          ),
          _TransitionTile(
            label: 'CubeRoute — horizontal axis (vertical flip)',
            color: const Color(0xFFd35400),
            icon: Icons.flip_camera_android_rounded,
            onTap: () => context.pushCube(
              const DetailPage(
                title: 'Cube — horizontal',
                color: Color(0xFFd35400),
                icon: Icons.flip_camera_android_rounded,
              ),
              axis: CubeAxis.horizontal,
            ),
          ),
          const SizedBox(height: 16),
          const _SectionHeader('MotionRoute factory'),
          _TransitionTile(
            label: 'MotionRoute.fade()',
            color: const Color(0xFF2c3e50),
            icon: Icons.auto_awesome_rounded,
            onTap: () => Navigator.of(context).push(
              MotionRoute.fade(
                page: const DetailPage(
                  title: 'Factory Fade',
                  color: Color(0xFF2c3e50),
                  icon: Icons.auto_awesome_rounded,
                ),
              ),
            ),
          ),
          _TransitionTile(
            label: 'MotionRoute.slide() — bouncy curve',
            color: const Color(0xFF34495e),
            icon: Icons.auto_fix_high_rounded,
            onTap: () => Navigator.of(context).push(
              MotionRoute.slide(
                page: const DetailPage(
                  title: 'Factory Slide',
                  color: Color(0xFF34495e),
                  icon: Icons.auto_fix_high_rounded,
                ),
                curve: Curves.elasticOut,
                duration: const Duration(milliseconds: 600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 1.4,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _TransitionTile extends StatelessWidget {
  const _TransitionTile({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        title: Text(label, style: const TextStyle(fontSize: 13)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
