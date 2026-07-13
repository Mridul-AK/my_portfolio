import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/hoverable.dart';
import '../widgets/section.dart';
import '../widgets/tag_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Section(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader('What I do', 'Skills & expertise',
            sub: 'A modern toolkit for building production-grade Flutter apps end to end.'),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth < 560 ? 1 : (c.maxWidth < 920 ? 2 : 4);
          const gap = 18.0;
          final w = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(
            spacing: gap, runSpacing: gap,
            children: skills.map((s) => SizedBox(width: w, child: _SkillCard(s))).toList(),
          );
        }),
      ]),
    );
  }
}

class _SkillCard extends StatelessWidget {
  final Skill skill;
  const _SkillCard(this.skill);
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, h ? -5 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: h ? AppColors.cardHover : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: h ? AppColors.border2 : AppColors.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(gradient: kGradient, borderRadius: BorderRadius.circular(13)),
            child: Icon(skill.icon, color: const Color(0xFF06132C), size: 24),
          ),
          const SizedBox(height: 16),
          Text(skill.title, style: AppText.sora(18, w: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(skill.desc, style: AppText.inter(14, color: AppColors.muted, height: 1.55)),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: skill.chips.map((e) => TagChip(e)).toList()),
        ]),
      ),
    );
  }
}
