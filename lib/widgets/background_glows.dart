import 'package:flutter/material.dart';
import '../theme.dart';

/// Soft radial color glows painted behind the page content.
class BackgroundGlows extends StatelessWidget {
  const BackgroundGlows({super.key});

  Widget _glow(Color c, double size, double opacity) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [c.withValues(alpha: opacity), c.withValues(alpha: 0)]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(children: [
        Positioned(top: -180, left: -160, child: _glow(AppColors.accent2, 560, .35)),
        Positioned(top: 360, right: -200, child: _glow(AppColors.accent3, 520, .26)),
        Positioned(bottom: -160, left: 120, child: _glow(AppColors.accent, 480, .20)),
      ]),
    );
  }
}
