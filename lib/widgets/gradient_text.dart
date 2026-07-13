import 'package:flutter/material.dart';
import '../theme.dart';

/// Paints [text] with the app's emerald gradient via a [ShaderMask].
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? align;
  const GradientText(this.text, {super.key, required this.style, this.align});
  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (b) => kGradient.createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
      blendMode: BlendMode.srcIn,
      child: Text(text, textAlign: align, style: style.copyWith(color: Colors.white)),
    );
  }
}
