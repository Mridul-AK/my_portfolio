import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_text.dart';
import '../widgets/section.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    final left = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('ABOUT ME', style: AppText.inter(13, w: FontWeight.w600, color: AppColors.accent, spacing: 2.2)),
      const SizedBox(height: 12),
      Text('Turning ideas into', style: AppText.sora(mobile ? 28 : 38, w: FontWeight.w800)),
      GradientText('polished mobile apps', style: AppText.sora(mobile ? 28 : 38, w: FontWeight.w800)),
      const SizedBox(height: 18),
      Text(Profile.aboutLine1, style: AppText.inter(16, color: AppColors.muted, height: 1.7)),
      const SizedBox(height: 14),
      Text(Profile.aboutLine2, style: AppText.inter(16, color: AppColors.muted, height: 1.7)),
    ]);
    final right = _infoGrid(context);
    return Section(
      child: mobile
          ? Column(children: [left, const SizedBox(height: 36), right])
          : Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(child: left),
              const SizedBox(width: 50),
              Expanded(child: right),
            ]),
    );
  }

  Widget _infoGrid(BuildContext context) {
    final cols = isCompact(context) ? 1 : 2;
    return LayoutBuilder(builder: (context, c) {
      const gap = 14.0;
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(
        spacing: gap, runSpacing: gap,
        children: info
            .map((i) => SizedBox(
                  width: w,
                  child: GlassCard(
                    radius: 13,
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(i.k.toUpperCase(), style: AppText.inter(12, color: AppColors.faint, spacing: 1.2)),
                      const SizedBox(height: 3),
                      Text(i.v, style: AppText.inter(15, w: FontWeight.w600)),
                    ]),
                  ),
                ))
            .toList(),
      );
    });
  }
}
