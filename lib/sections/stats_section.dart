import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_text.dart';
import '../widgets/section.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});
  @override
  Widget build(BuildContext context) {
    final cols = isCompact(context) ? 2 : 4;
    return Section(
      padding: EdgeInsets.symmetric(horizontal: isMobile(context) ? 22 : 24, vertical: 10),
      child: LayoutBuilder(builder: (context, c) {
        const gap = 18.0;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap, runSpacing: gap,
          children: stats
              .map((s) => SizedBox(
                    width: w,
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                      child: Column(children: [
                        GradientText(s.value, style: AppText.sora(34, w: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(s.label, textAlign: TextAlign.center, style: AppText.inter(14, color: AppColors.muted)),
                      ]),
                    ),
                  ))
              .toList(),
        );
      }),
    );
  }
}
