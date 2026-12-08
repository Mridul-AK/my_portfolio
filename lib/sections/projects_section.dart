import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../utils.dart';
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
              if (p.liveUrl != null || p.githubUrl != null)
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 16,
                    runSpacing: 10,
                    children: [
                      if (p.liveUrl != null)
                        _ProjectLink('Live Web Demo', Icons.open_in_new, p.liveUrl!),
                      if (p.githubUrl != null)
                        _ProjectLink('GitHub', Icons.code, p.githubUrl!),
                    ],
                  ),
                )
              else
                Row(children: [
                  const Icon(Icons.business_center_outlined, size: 15, color: AppColors.muted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Enterprise Project · Telious Technologies',
                      style: AppText.inter(13, w: FontWeight.w500, color: AppColors.muted),
                    ),
                  ),
                ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _ProjectLink extends StatelessWidget {
  final String label;
  final IconData icon;
  final String url;
  const _ProjectLink(this.label, this.icon, this.url);
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => GestureDetector(
        onTap: () => openUrl(url),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 15, color: h ? AppColors.text : AppColors.accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppText.inter(
              14,
              w: FontWeight.w600,
              color: h ? AppColors.text : AppColors.accent,
            ),
          ),
        ]),
      ),
    );
  }
}
