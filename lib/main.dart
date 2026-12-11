import 'package:flutter/material.dart';

import 'data/profile.dart';
import 'sections.dart';
import 'theme.dart';
import 'widgets.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${Profile.name} · ${Profile.role}',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _keys = {
    'Experience': GlobalKey(),
    'Projects': GlobalKey(),
    'Skills': GlobalKey(),
    'AI': GlobalKey(),
    'Contact': GlobalKey(),
  };

  void _scrollTo(String name) {
    final ctx = _keys[name]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background.withValues(alpha: 0.92),
        surfaceTintColor: Colors.transparent,
        titleSpacing: mobile ? 20 : 40,
        title: Text(
          'Dinesh Kumar Atti',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        actions: mobile
            ? null
            : [
                for (final name in _keys.keys)
                  TextButton(
                    onPressed: () => _scrollTo(name),
                    style: TextButton.styleFrom(foregroundColor: AppColors.muted),
                    child: Text(name),
                  ),
                const SizedBox(width: 32),
              ],
      ),
      endDrawer: mobile
          ? Drawer(
              backgroundColor: AppColors.surface,
              child: SafeArea(
                child: ListView(
                  children: [
                    for (final name in _keys.keys)
                      Builder(
                        builder: (ctx) => ListTile(
                          title: Text(name),
                          onTap: () {
                            Navigator.of(ctx).pop();
                            _scrollTo(name);
                          },
                        ),
                      ),
                  ],
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroSection(onContact: () => _scrollTo('Contact')),
            const StatsSection(),
            ExperienceSection(key: _keys['Experience']),
            ProjectsSection(key: _keys['Projects']),
            SkillsSection(key: _keys['Skills']),
            AiSection(key: _keys['AI']),
            ContactSection(key: _keys['Contact']),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
