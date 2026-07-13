import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
      child: Text(
        '© 2026 ${Profile.name} · Built with Flutter · Designed for mobile and web',
        textAlign: TextAlign.center,
        style: AppText.inter(14, color: AppColors.faint),
      ),
    );
  }
}
