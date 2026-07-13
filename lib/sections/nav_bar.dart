import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/buttons.dart';
import '../widgets/gradient_text.dart';
import '../widgets/hoverable.dart';

/// Sticky translucent navigation bar (desktop links / mobile menu button).
class NavBar extends StatelessWidget {
  final void Function(String) onNav;
  final VoidCallback onMail;
  const NavBar({super.key, required this.onNav, required this.onMail});

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.bg.withValues(alpha: .6),
            border: const Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1140),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: mobile ? 22 : 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [
                      Container(
                        width: 34, height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(gradient: kGradient, borderRadius: BorderRadius.circular(10)),
                        child: Text(Profile.initials, style: AppText.sora(15, color: const Color(0xFF04122A))),
                      ),
                      const SizedBox(width: 10),
                      Row(children: [
                        Text('Mridul', style: AppText.sora(18, color: AppColors.text)),
                        GradientText('.dev', style: AppText.sora(18)),
                      ]),
                    ]),
                    if (mobile)
                      Builder(
                        builder: (ctx) => IconButton(
                          icon: const Icon(Icons.menu, color: AppColors.text),
                          onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                        ),
                      )
                    else
                      Row(children: [
                        _NavLink('About', () => onNav('about')),
                        _NavLink('Skills', () => onNav('skills')),
                        _NavLink('Experience', () => onNav('experience')),
                        _NavLink('Projects', () => onNav('projects')),
                        const SizedBox(width: 14),
                        GradientButton('Hire me', onTap: onMail),
                      ]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavLink(this.label, this.onTap);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Hoverable(
        builder: (h) => GestureDetector(
          onTap: onTap,
          child: Text(label, style: AppText.inter(15, w: FontWeight.w500, color: h ? AppColors.text : AppColors.muted)),
        ),
      ),
    );
  }
}

/// Slide-out menu shown on mobile.
class MobileMenu extends StatelessWidget {
  final void Function(String) onTap;
  const MobileMenu({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) {
    Widget item(String label, String id) => ListTile(
          title: Text(label, style: AppText.inter(17, w: FontWeight.w500)),
          onTap: () {
            Navigator.pop(context);
            Future.delayed(const Duration(milliseconds: 250), () => onTap(id));
          },
        );
    return Drawer(
      backgroundColor: AppColors.bg2,
      child: SafeArea(
        child: Column(children: [
          const SizedBox(height: 12),
          item('About', 'about'),
          item('Skills', 'skills'),
          item('Experience', 'experience'),
          item('Projects', 'projects'),
          item('Contact', 'contact'),
        ]),
      ),
    );
  }
}
