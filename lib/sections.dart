import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'data/profile.dart';
import 'theme.dart';
import 'widgets.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    final text = Theme.of(context).textTheme;

    final intro = Column(
      crossAxisAlignment: mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Tag('${Profile.role} · ${Profile.company}', strong: true),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(
            Profile.name,
            textAlign: mobile ? TextAlign.center : TextAlign.start,
            style: text.displayLarge?.copyWith(fontSize: mobile ? 38 : 56),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          Profile.tagline,
          textAlign: mobile ? TextAlign.center : TextAlign.start,
          style: text.bodyLarge?.copyWith(fontSize: mobile ? 17 : 20, color: AppColors.text),
        ),
        const SizedBox(height: 12),
        Text(
          Profile.summary,
          textAlign: mobile ? TextAlign.center : TextAlign.start,
          style: text.bodyLarge,
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: mobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            FilledButton.icon(
              onPressed: () => openLink(Profile.resume),
              icon: const Icon(Icons.description_outlined, size: 18),
              label: const Text('View resume'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.background,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onContact,
              icon: const Icon(Icons.mail_outline, size: 18),
              label: const Text('Get in touch'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.text,
                side: const BorderSide(color: AppColors.border),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const SocialRow(),
      ],
    );

    final photo = Semantics(
      image: true,
      label: 'Photo of ${Profile.name}',
      child: Container(
        width: mobile ? 180 : 320,
        height: mobile ? 180 : 320,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [AppColors.accent, AppColors.accentAlt]),
          boxShadow: [BoxShadow(color: AppColors.accent.withValues(alpha: 0.25), blurRadius: 60)],
        ),
        padding: const EdgeInsets.all(4),
        child: ClipOval(
          child: Image.asset(Profile.photo, fit: BoxFit.cover),
        ),
      ),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(mobile ? 20 : 40, mobile ? 40 : 96, mobile ? 20 : 40, mobile ? 48 : 96),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.7, -0.6),
          radius: 1.2,
          colors: [Color(0xFF13274A), AppColors.background],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.content),
          child: mobile
              ? Column(children: [photo, const SizedBox(height: 28), intro])
              : Row(children: [Expanded(flex: 3, child: intro), const SizedBox(width: 56), photo]),
        ),
      ),
    );
  }
}

class SocialRow extends StatelessWidget {
  const SocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    final links = [
      (FontAwesomeIcons.github, 'GitHub', Profile.github),
      (FontAwesomeIcons.linkedin, 'LinkedIn', Profile.linkedin),
      (FontAwesomeIcons.envelope, 'Email', 'mailto:${Profile.email}'),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (icon, label, url) in links)
          IconButton(
            onPressed: () => openLink(url),
            tooltip: label,
            icon: FaIcon(icon, size: 20, color: AppColors.muted),
          ),
      ],
    );
  }
}

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 40, vertical: 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.content),
          child: ResponsiveGrid(
            maxColumns: 4,
            minItemWidth: 160,
            spacing: 16,
            children: [
              for (final s in stats)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShaderMask(
                        shaderCallback: (r) =>
                            const LinearGradient(colors: [AppColors.accent, AppColors.accentAlt]).createShader(r),
                        child: Text(s.value,
                            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                      const SizedBox(height: 4),
                      Text(s.label, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final mobile = isMobile(context);
    return Section(
      eyebrow: 'Experience',
      title: 'Where I have worked',
      child: Column(
        children: [
          for (var i = 0; i < jobs.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == 0 ? AppColors.accent : AppColors.surfaceHigh,
                          border: Border.all(color: AppColors.accent, width: 2),
                        ),
                      ),
                      if (i != jobs.length - 1)
                        Expanded(child: Container(width: 2, color: AppColors.border)),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(jobs[i].role, style: text.headlineSmall?.copyWith(fontSize: mobile ? 19 : 22)),
                              Tag(jobs[i].period),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(jobs[i].company, style: text.titleMedium?.copyWith(color: AppColors.accent)),
                          if (jobs[i].note != null) ...[
                            const SizedBox(height: 4),
                            Text(jobs[i].note!, style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
                          ],
                          const SizedBox(height: 12),
                          for (final p in jobs[i].points)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 9, right: 12),
                                    child: Icon(Icons.circle, size: 6, color: AppColors.accent),
                                  ),
                                  Expanded(child: Text(p, style: text.bodyMedium)),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Section(
      eyebrow: 'Projects',
      title: 'Selected work',
      tinted: true,
      child: ResponsiveGrid(
        children: [
          for (final p in projects)
            HoverCard(
              onTap: p.link == null ? null : () => openLink(p.link!),
              semanticLabel: p.link == null ? null : 'Open ${p.title} on GitHub',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(p.kind.toUpperCase(), style: text.labelSmall)),
                      if (p.link != null) const Icon(Icons.north_east, size: 18, color: AppColors.muted),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(p.title, style: text.headlineSmall),
                  const SizedBox(height: 8),
                  Text(p.description, style: text.bodyMedium),
                  const SizedBox(height: 16),
                  Wrap(spacing: 8, runSpacing: 8, children: [for (final t in p.tags) Tag(t)]),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Section(
      eyebrow: 'Skills',
      title: 'What I work with',
      child: ResponsiveGrid(
        minItemWidth: 320,
        children: [
          for (final g in skillGroups)
            HoverCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(g.title, style: text.titleMedium),
                  const SizedBox(height: 14),
                  Wrap(spacing: 8, runSpacing: 8, children: [for (final s in g.items) Tag(s)]),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class AiSection extends StatelessWidget {
  const AiSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Section(
      eyebrow: 'AI-driven development',
      title: 'How I build with AI',
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Text(
              'AI coding agents and LLMs are part of my daily workflow: planning features, writing and '
              'refactoring code, reviewing changes, and generating tests and documentation. I use cloud '
              'models for heavy lifting and local models when I want to experiment privately.',
              style: text.bodyLarge,
            ),
          ),
          const SizedBox(height: 32),
          ResponsiveGrid(
            minItemWidth: 300,
            children: [
              for (final t in aiTools)
                HoverCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.accentAlt.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.auto_awesome, size: 20, color: AppColors.accentAlt),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name, style: text.titleMedium),
                            const SizedBox(height: 4),
                            Text(t.use, style: text.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final mobile = isMobile(context);
    return Section(
      eyebrow: 'Contact',
      title: "Let's build something",
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(mobile ? 24 : 40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(colors: [
            AppColors.accent.withValues(alpha: 0.15),
            AppColors.accentAlt.withValues(alpha: 0.15),
          ]),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Open to conversations about senior Flutter, mobile lead and IoT roles.',
              style: text.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text('${Profile.location} · ${Profile.email}', style: text.bodyLarge),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => openLink('mailto:${Profile.email}'),
                  icon: const Icon(Icons.mail_outline, size: 18),
                  label: const Text('Email me'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.background,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => openLink(Profile.linkedin),
                  icon: const FaIcon(FontAwesomeIcons.linkedin, size: 16),
                  label: const Text('Connect on LinkedIn'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.text,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
      child: Text(
        '© ${DateTime.now().year} ${Profile.name} · Built with Flutter',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
