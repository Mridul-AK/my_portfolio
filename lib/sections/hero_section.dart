import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../utils.dart';
import '../widgets/buttons.dart';
import '../widgets/gradient_text.dart';
import '../widgets/hoverable.dart';
import '../widgets/section.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onViewWork;
  const HeroSection({super.key, this.onViewWork});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    final text = _heroText(context);
    const avatar = _AvatarCard();
    return Section(
      padding: EdgeInsets.symmetric(horizontal: mobile ? 22 : 24, vertical: mobile ? 30 : 60),
      child: mobile
          ? Column(children: [avatar, const SizedBox(height: 44), text])
          : Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(child: text),
              const SizedBox(width: 30),
              avatar,
            ]),
    );
  }

  Widget _heroText(BuildContext context) {
    final mobile = isMobile(context);
    return Column(
      crossAxisAlignment: mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
          decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.border)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF33D17A), shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Flexible(child: Text('Available for new projects', style: AppText.inter(13, color: AppColors.muted))),
          ]),
        ),
        const SizedBox(height: 24),
        if (mobile) ...[
          Text("Hi, I'm Mridul.", textAlign: TextAlign.center, style: AppText.sora(40, w: FontWeight.w800)),
          GradientText('Flutter Developer.', align: TextAlign.center, style: AppText.sora(40, w: FontWeight.w800)),
        ] else ...[
          Text("Hi, I'm Mridul.", style: AppText.sora(58, w: FontWeight.w800, height: 1.08)),
          GradientText('Flutter Developer.', style: AppText.sora(58, w: FontWeight.w800)),
        ],
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(Profile.tagline,
              textAlign: mobile ? TextAlign.center : TextAlign.start,
              style: AppText.inter(17, color: AppColors.muted, height: 1.6)),
        ),
        const SizedBox(height: 30),
        Wrap(spacing: 14, runSpacing: 14, alignment: mobile ? WrapAlignment.center : WrapAlignment.start, children: [
          GradientButton('View my work', icon: Icons.arrow_forward, onTap: onViewWork ?? () {}),
          GhostButton('Download CV', icon: Icons.download, onTap: () {}),
        ]),
        const SizedBox(height: 30),
        Row(mainAxisSize: MainAxisSize.min, children: [
          _SocialIcon(Icons.code, Profile.github),
          const SizedBox(width: 14),
          _SocialIcon(Icons.business_center, Profile.linkedin),
          const SizedBox(width: 14),
          _SocialIcon(Icons.mail_outline, 'mailto:${Profile.email}'),
        ]),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String url;
  const _SocialIcon(this.icon, this.url);
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => GestureDetector(
        onTap: () => openUrl(url),
        child: Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: h ? AppColors.accent : AppColors.border),
          ),
          child: Icon(icon, size: 20, color: h ? AppColors.accent : AppColors.muted),
        ),
      ),
    );
  }
}

class _AvatarCard extends StatelessWidget {
  const _AvatarCard();
  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    final size = compact ? 240.0 : 300.0;
    return SizedBox(
      width: size + 80,
      height: size + 40,
      child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
        Container(
          width: size, height: size,
          decoration: BoxDecoration(gradient: kGradient, borderRadius: BorderRadius.circular(30)),
          alignment: Alignment.center,
          child: Text(Profile.initials, style: AppText.sora(compact ? 80 : 96, color: const Color(0xE606122A))),
        ),
        if (!compact) ...const [
          Positioned(top: 8, left: 4, child: _FloatChip(Icons.star, '3 Years', 'Experience')),
          Positioned(bottom: 18, right: 0, child: _FloatChip(Icons.bolt, '6+', 'Apps shipped')),
          Positioned(bottom: 120, left: 0, child: _FloatChip(Icons.flutter_dash, 'Expert', 'Flutter')),
        ],
      ]),
    );
  }
}

class _FloatChip extends StatelessWidget {
  final IconData icon;
  final String big;
  final String small;
  const _FloatChip(this.icon, this.big, this.small);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xEB0C1122),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border2),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 30, height: 30,
          decoration: BoxDecoration(color: AppColors.chipBg, borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, size: 17, color: AppColors.accent),
        ),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text(small, style: AppText.inter(11, color: AppColors.muted)),
          Text(big, style: AppText.sora(15, color: AppColors.text)),
        ]),
      ]),
    );
  }
}
