import 'package:flutter/material.dart';
import '../theme.dart';

/// Centers content to a max width with responsive vertical/horizontal padding.
class Section extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const Section({super.key, required this.child, this.padding});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1140),
        child: Padding(
          padding: padding ??
              EdgeInsets.symmetric(horizontal: mobile ? 22 : 24, vertical: mobile ? 60 : 90),
          child: child,
        ),
      ),
    );
  }
}

/// Eyebrow + title + optional subtitle block that opens most sections.
class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? sub;
  const SectionHeader(this.eyebrow, this.title, {super.key, this.sub});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow.toUpperCase(),
            style: AppText.inter(13, w: FontWeight.w600, color: AppColors.accent, spacing: 2.2)),
        const SizedBox(height: 12),
        Text(title, style: AppText.sora(mobile ? 28 : 40, w: FontWeight.w800)),
        if (sub != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(sub!, style: AppText.inter(16, color: AppColors.muted, height: 1.6)),
          ),
        ],
        const SizedBox(height: 44),
      ],
    );
  }
}
