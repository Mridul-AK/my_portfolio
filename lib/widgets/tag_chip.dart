import 'package:flutter/material.dart';
import '../theme.dart';

/// Small pill used for tech tags (Flutter, Dart, Firebase…).
class TagChip extends StatelessWidget {
  final String label;
  const TagChip(this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.chipBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.chipBorder),
      ),
      child: Text(label, style: AppText.inter(13, w: FontWeight.w500, color: AppColors.chipText)),
    );
  }
}
