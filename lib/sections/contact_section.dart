import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/buttons.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_text.dart';
import '../widgets/section.dart';

class ContactSection extends StatelessWidget {
  final VoidCallback onMail;
  const ContactSection({super.key, required this.onMail});
  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Section(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: mobile ? 24 : 54, vertical: mobile ? 40 : 54),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [AppColors.accent.withValues(alpha: .08), AppColors.accent3.withValues(alpha: .06)],
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(children: [
          Text('GET IN TOUCH', style: AppText.inter(13, w: FontWeight.w600, color: AppColors.accent, spacing: 2.2)),
          const SizedBox(height: 14),
          Wrap(alignment: WrapAlignment.center, children: [
            Text("Let's build something ", textAlign: TextAlign.center, style: AppText.sora(mobile ? 26 : 38, w: FontWeight.w800)),
            GradientText('great together', style: AppText.sora(mobile ? 26 : 38, w: FontWeight.w800)),
          ]),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              "Have an app idea or a role in mind? I'm open to freelance projects and full-time opportunities. I usually reply within a day.",
              textAlign: TextAlign.center,
              style: AppText.inter(16, color: AppColors.muted, height: 1.6),
            ),
          ),
          const SizedBox(height: 28),
          GradientButton('Say hello', icon: Icons.mail_outline, onTap: onMail),
          const SizedBox(height: 30),
          if (mobile)
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: const [
              _ContactPill(Icons.mail_outline, Profile.email, expand: true),
              SizedBox(height: 12),
              _ContactPill(Icons.call_outlined, Profile.phone, expand: true),
              SizedBox(height: 12),
              _ContactPill(Icons.location_on_outlined, Profile.location, expand: true),
            ])
          else
            Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center, children: const [
              _ContactPill(Icons.mail_outline, Profile.email),
              _ContactPill(Icons.call_outlined, Profile.phone),
              _ContactPill(Icons.location_on_outlined, Profile.location),
            ]),
        ]),
      ),
    );
  }
}

class _ContactPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool expand;
  const _ContactPill(this.icon, this.label, {this.expand = false});
  @override
  Widget build(BuildContext context) {
    final text = Text(label, style: AppText.inter(15, color: AppColors.text));
    return GlassCard(
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min, children: [
        Icon(icon, size: 18, color: AppColors.accent),
        const SizedBox(width: 10),
        expand ? Expanded(child: text) : text,
      ]),
    );
  }
}
