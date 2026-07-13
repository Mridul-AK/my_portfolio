import 'package:flutter/material.dart';
import '../theme.dart';
import 'hoverable.dart';

/// Filled gradient call-to-action button.
class GradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  const GradientButton(this.label, {super.key, this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, h ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            gradient: kGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: h
                ? [BoxShadow(color: AppColors.accent.withValues(alpha: .45), blurRadius: 26, offset: const Offset(0, 10))]
                : const [],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(label, style: AppText.inter(15, w: FontWeight.w600, color: const Color(0xFF06132C))),
            if (icon != null) ...[
              const SizedBox(width: 8),
              Icon(icon, size: 18, color: const Color(0xFF06132C)),
            ],
          ]),
        ),
      ),
    );
  }
}

/// Outlined / ghost button.
class GhostButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  const GhostButton(this.label, {super.key, this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Hoverable(
      builder: (h) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: h ? AppColors.accent : AppColors.border2),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 18, color: h ? AppColors.accent : AppColors.text), const SizedBox(width: 8)],
            Text(label, style: AppText.inter(15, w: FontWeight.w600, color: h ? AppColors.accent : AppColors.text)),
          ]),
        ),
      ),
    );
  }
}
