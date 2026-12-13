// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A soft, modern gradient backdrop with a few blurred colour glows.
///
/// It is purely decorative, so it ignores all pointer events.
class PortfolioBackground extends StatelessWidget {
  const PortfolioBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final bool isDark = brightness == Brightness.dark;

    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppTheme.backgroundGradient(brightness),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -160,
              right: -110,
              child: _Glow(size: 420, color: AppTheme.glowPrimary(brightness)),
            ),
            Positioned(
              bottom: -180,
              left: -130,
              child: _Glow(
                size: 400,
                color: AppTheme.glowSecondary(brightness),
              ),
            ),
            Positioned(
              top: 320,
              left: -190,
              child: _Glow(
                size: 320,
                color: Theme.of(context).colorScheme.tertiary
                    .withValues(alpha: isDark ? 0.14 : 0.08),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A single circular colour glow that fades out smoothly.
class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
