import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'data.dart';
import 'theme.dart';
import 'utils.dart';
import 'widgets/background_glows.dart';
import 'sections/nav_bar.dart';
import 'sections/hero_section.dart';
import 'sections/stats_section.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/experience_section.dart';
import 'sections/projects_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${Profile.name} — ${Profile.role}',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const _AppScrollBehavior(),
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.bg,
          primary: AppColors.accent,
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

/// Allows mouse/trackpad drag-to-scroll on the web build.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();
  @override
  Set<PointerDeviceKind> get dragDevices =>
      {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad};
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});
  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _keys = {
    'about': GlobalKey(),
    'skills': GlobalKey(),
    'experience': GlobalKey(),
    'projects': GlobalKey(),
    'contact': GlobalKey(),
  };

  void _scrollTo(String id) {
    final ctx = _keys[id]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Scaffold(
      endDrawer: mobile ? MobileMenu(onTap: _scrollTo) : null,
      body: Stack(
        children: [
          const BackgroundGlows(),
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const SizedBox(height: 78),
                HeroSection(onViewWork: () => _scrollTo('projects')),
                const StatsSection(),
                KeyedSubtree(key: _keys['about'], child: const AboutSection()),
                KeyedSubtree(key: _keys['skills'], child: const SkillsSection()),
                KeyedSubtree(key: _keys['experience'], child: const ExperienceSection()),
                KeyedSubtree(key: _keys['projects'], child: const ProjectsSection()),
                KeyedSubtree(
                  key: _keys['contact'],
                  child: ContactSection(onMail: () => openUrl('mailto:${Profile.email}')),
                ),
                const FooterSection(),
              ],
            ),
          ),
          Positioned(
            top: 0, left: 0, right: 0,
            child: NavBar(onNav: _scrollTo, onMail: () => openUrl('mailto:${Profile.email}')),
          ),
        ],
      ),
    );
  }
}
