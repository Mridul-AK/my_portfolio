import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/section.dart';
import '../widgets/tag_chip.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Section(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader('Career', 'Work experience',
            sub: 'Three years building and shipping apps across two product teams.'),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: Column(
            children: jobs.asMap().entries.map((e) {
              final last = e.key == jobs.length - 1;
              return _TimelineItem(e.value, isLast: last);
            }).toList(),
          ),
        ),
      ]),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Job job;
  final bool isLast;
  const _TimelineItem(this.job, {required this.isLast});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: AppColors.chipBg, borderRadius: BorderRadius.circular(20)),
      child: Text(job.date, style: AppText.inter(13, w: FontWeight.w600, color: AppColors.chipText)),
    );
    final header = mobile
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(job.role, style: AppText.sora(20, w: FontWeight.w700)),
            const SizedBox(height: 8),
            badge,
          ])
        : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: [
            Flexible(child: Text(job.role, style: AppText.sora(20, w: FontWeight.w700))),
            const SizedBox(width: 12),
            badge,
          ]);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: mobile ? 46 : 58, // space for timeline indicator
            bottom: isLast ? 0 : 34,
          ),
          child: GlassCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              header,
              const SizedBox(height: 6),
              Text(job.company, style: AppText.inter(15, w: FontWeight.w600, color: AppColors.muted)),
              if (job.techStack.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: job.techStack.map((t) => TagChip(t)).toList(),
                ),
              ],
              const SizedBox(height: 14),
              ...job.points.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2, right: 10),
                        child: Icon(Icons.play_arrow_rounded, size: 16, color: AppColors.accent),
                      ),
                      Expanded(child: Text(p, style: AppText.inter(15, color: AppColors.muted, height: 1.5))),
                    ]),
                  )),
            ]),
          ),
        ),
        Positioned(
          left: 11, // center of the 38px left area
          top: 24,  // align with top of the card text content
          bottom: 0,
          width: 16,
          child: Column(children: [
            Container(
              width: 16, height: 16,
              decoration: BoxDecoration(
                color: AppColors.accent, shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.accent.withValues(alpha: .18), blurRadius: 0, spreadRadius: 5)],
              ),
            ),
            if (!isLast)
              Expanded(
                child: Container(
                  width: 2,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.accent, AppColors.accent3]),
                  ),
                ),
              ),
          ]),
        ),
      ],
    );
  }
}
