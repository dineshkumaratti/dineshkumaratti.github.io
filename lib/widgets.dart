import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'theme.dart';

Future<void> openLink(String url) =>
    launchUrl(Uri.parse(url), webOnlyWindowName: url.startsWith('mailto:') ? '_self' : '_blank');

bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < Breakpoints.mobile;

class Section extends StatelessWidget {
  const Section({super.key, required this.eyebrow, required this.title, required this.child, this.tinted = false});

  final String eyebrow;
  final String title;
  final Widget child;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);
    return Container(
      width: double.infinity,
      color: tinted ? AppColors.surface.withValues(alpha: 0.45) : null,
      padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 40, vertical: mobile ? 56 : 88),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.content),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(eyebrow.toUpperCase(), style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 10),
              Semantics(
                header: true,
                child: Text(title, style: Theme.of(context).textTheme.displaySmall),
              ),
              SizedBox(height: mobile ? 28 : 44),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.strong = false});

  final String label;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: strong ? AppColors.accent.withValues(alpha: 0.12) : AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: strong ? AppColors.accent.withValues(alpha: 0.4) : AppColors.border),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 13, color: strong ? AppColors.accent : AppColors.text, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class HoverCard extends StatefulWidget {
  const HoverCard({super.key, required this.child, this.onTap, this.semanticLabel});

  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _hover ? AppColors.accent.withValues(alpha: 0.6) : AppColors.border),
        boxShadow: _hover
            ? [BoxShadow(color: AppColors.accent.withValues(alpha: 0.12), blurRadius: 24, offset: const Offset(0, 8))]
            : const [],
      ),
      child: widget.child,
    );
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: widget.onTap == null
          ? card
          : Semantics(
              button: true,
              label: widget.semanticLabel,
              child: GestureDetector(onTap: widget.onTap, child: card),
            ),
    );
  }
}

/// Lays children out in equal-width columns that collapse to one column on narrow screens.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({super.key, required this.children, this.maxColumns = 3, this.minItemWidth = 300, this.spacing = 20});

  final List<Widget> children;
  final int maxColumns;
  final double minItemWidth;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final columns = (constraints.maxWidth / minItemWidth).floor().clamp(1, maxColumns);
      final width = (constraints.maxWidth - spacing * (columns - 1)) / columns;
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: [for (final c in children) SizedBox(width: width, child: c)],
      );
    });
  }
}
