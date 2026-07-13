import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/hoverable.dart';
import '../widgets/section.dart';
import '../widgets/tag_chip.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Section(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader('Portfolio', 'Featured projects',
            sub: "A selection of apps I've designed, built and shipped."),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth < 680 ? 1 : 2;
          const gap = 22.0;
          final w = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(
            spacing: gap, runSpacing: gap,
            children: projects.map((p) => SizedBox(width: w, child: _ProjectCard(p))).toList(),
          );
        }),
      ]),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final Project p;
  const _ProjectCard(this.p);
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        transform: Matrix4.translationValues(0, h ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: h ? AppColors.border2 : AppColors.border),
          boxShadow: h ? [BoxShadow(color: Colors.black.withValues(alpha: .5), blurRadius: 40, offset: const Offset(0, 20))] : const [],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 140,
            decoration: BoxDecoration(gradient: LinearGradient(colors: p.banner, begin: Alignment.topLeft, end: Alignment.bottomRight)),
            alignment: Alignment.center,
            child: Icon(p.icon, size: 50, color: Colors.white.withValues(alpha: .92)),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.name, style: AppText.sora(20, w: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(p.desc, style: AppText.inter(15, color: AppColors.muted, height: 1.5)),
              const SizedBox(height: 16),
              Wrap(spacing: 8, runSpacing: 8, children: p.chips.map((e) => TagChip(e)).toList()),
              const SizedBox(height: 18),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Row(children: [
                  Text('Case study', style: AppText.inter(14, w: FontWeight.w600, color: AppColors.accent)),
                  const Icon(Icons.arrow_forward, size: 15, color: AppColors.accent),
                ]),
                Row(children: [
                  const Icon(Icons.star_border, size: 16, color: AppColors.accent),
                  const SizedBox(width: 4),
                  Text('GitHub', style: AppText.inter(14, w: FontWeight.w600, color: AppColors.accent)),
                ]),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
