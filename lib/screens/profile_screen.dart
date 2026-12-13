// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/profile_data.dart';
import '../models/project_model.dart';
import '../theme/app_theme.dart';
import '../utils/link_launcher.dart';
import '../widgets/contact_row.dart';
import '../widgets/empty_state.dart';
import '../widgets/portfolio_background.dart';
import '../widgets/profile_header.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_chip.dart';

/// The single, vertically scrollable portfolio screen.
///
/// It receives the current theme state and a callback so that the theme can be
/// toggled from the AppBar. The [projects] parameter defaults to the real
/// project list and can be replaced with an empty list to show the empty state.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    this.projects = ProfileData.projects,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final List<Project> projects;

  // The layout switches to two columns at this width.
  static const double breakpoint = 600;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Keys let the hero buttons scroll to the matching sections.
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final BuildContext? target = key.currentContext;
    if (target == null) {
      return;
    }
    await Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      alignment: 0.04,
    );
  }

  Future<void> _openLink(String url, String label) async {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final bool opened = await openExternalLink(url);
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text('Could not open $label.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets mediaPadding = MediaQuery.paddingOf(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          const Positioned.fill(child: PortfolioBackground()),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              // Below 600 logical pixels we use a single stacked column.
              if (constraints.maxWidth < ProfileScreen.breakpoint) {
                return _buildNarrowLayout(context, mediaPadding);
              }
              return _buildWideLayout(context, mediaPadding);
            },
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return AppBar(
      titleSpacing: 20,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colorScheme.primary, colorScheme.tertiary],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                'SA',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text('Portfolio', style: theme.textTheme.titleMedium),
        ],
      ),
      actions: [
        Semantics(
          button: true,
          label: widget.isDarkMode
              ? 'Switch to light theme'
              : 'Switch to dark theme',
          child: IconButton(
            tooltip: widget.isDarkMode
                ? 'Switch to light theme'
                : 'Switch to dark theme',
            onPressed: widget.onToggleTheme,
            style: IconButton.styleFrom(
              backgroundColor: colorScheme.surfaceContainerHigh,
              foregroundColor: colorScheme.onSurface,
              minimumSize: const Size(48, 48),
            ),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return RotationTransition(
                  turns: animation,
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: Icon(
                widget.isDarkMode
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                key: ValueKey<bool>(widget.isDarkMode),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildNarrowLayout(BuildContext context, EdgeInsets mediaPadding) {
    return ListView(
      key: const Key('narrow-layout'),
      controller: _scrollController,
      // Building a little extra content keeps the "View projects" jump target
      // available even before the user has scrolled to it.
      scrollCacheExtent: const ScrollCacheExtent.pixels(2500),
      padding: EdgeInsets.fromLTRB(
        20,
        mediaPadding.top + kToolbarHeight + 12,
        20,
        mediaPadding.bottom + 32,
      ),
      children: [
        _profileHeader(),
        const SizedBox(height: 28),
        _introSection(context),
        const SizedBox(height: 28),
        _skillsSection(context),
        const SizedBox(height: 28),
        KeyedSubtree(key: _projectsKey, child: _projectsSection(context)),
        const SizedBox(height: 28),
        KeyedSubtree(key: _contactKey, child: _contactSection(context)),
        const SizedBox(height: 28),
        _footer(context),
      ],
    );
  }

  Widget _buildWideLayout(BuildContext context, EdgeInsets mediaPadding) {
    return SingleChildScrollView(
      key: const Key('wide-layout'),
      controller: _scrollController,
      padding: EdgeInsets.fromLTRB(
        32,
        mediaPadding.top + kToolbarHeight + 20,
        32,
        mediaPadding.bottom + 32,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _profileHeader(),
              const SizedBox(height: 32),
              Row(
                key: const Key('wide-columns'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left column: introduction and skills.
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _introSection(context),
                        const SizedBox(height: 28),
                        _skillsSection(context),
                      ],
                    ),
                  ),
                  const SizedBox(width: 28),
                  // Right column: contact details.
                  Expanded(
                    flex: 2,
                    child: KeyedSubtree(
                      key: _contactKey,
                      child: _contactSection(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              KeyedSubtree(key: _projectsKey, child: _projectsSection(context)),
              const SizedBox(height: 28),
              _footer(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    return ProfileHeader(
      fullName: ProfileData.fullName,
      title: ProfileData.professionalTitle,
      roles: ProfileData.roleList,
      imagePath: ProfileData.profileImagePath,
      onViewProjects: () => _scrollTo(_projectsKey),
      onOpenGithub: () => _openLink(ProfileData.githubUrl, 'GitHub profile'),
    );
  }

  /// The introduction is intentionally borderless and heading-free so it feels
  /// like a personal statement rather than a traditional "About" block.
  Widget _introSection(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppTheme.cardGradient(theme.brightness),
        ),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: isDark ? 0.16 : 0.05),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [colorScheme.primary, colorScheme.tertiary],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.format_quote_rounded,
                  size: 22,
                  color: colorScheme.onPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'THE PERSON BEHIND THE CODE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    letterSpacing: 1.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            ProfileData.about,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.9),
              height: 1.75,
            ),
          ),
        ],
      ),
    );
  }

  Widget _skillsSection(BuildContext context) {
    // Wrap is kept as the required layout widget. Inside the horizontal
    // SingleChildScrollView its width is unbounded, so it lays the chips out in
    // one row instead of stacking them vertically.
    final Widget chips = Wrap(
      key: const Key('skills-wrap'),
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final String skill in ProfileData.skills) SkillChip(skill: skill),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          title: 'Skills',
          subtitle: 'Tools I use to build web and mobile products',
          trailing: _CountPill(label: '${ProfileData.skills.length} tools'),
        ),
        SizedBox(
          height: 76,
          child: SingleChildScrollView(
            key: const Key('skills-scroll'),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: chips,
          ),
        ),
      ],
    );
  }

  Widget _projectsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          title: 'Projects',
          subtitle: 'Selected work and hands-on experiments',
          trailing: _CountPill(
            label:
                '${widget.projects.length.toString().padLeft(2, '0')} projects',
          ),
        ),
        if (widget.projects.isEmpty)
          const EmptyState()
        else
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              // Keep the first card comfortably visible on very small phones.
              final double cardWidth = constraints.maxWidth < 360
                  ? constraints.maxWidth
                  : 320;

              return SizedBox(
                height: 378,
                child: SingleChildScrollView(
                  key: const Key('projects-scroll'),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      for (
                        int index = 0;
                        index < widget.projects.length;
                        index++
                      ) ...[
                        ProjectCard(
                          project: widget.projects[index],
                          width: cardWidth,
                        ),
                        if (index != widget.projects.length - 1)
                          const SizedBox(width: 16),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _contactSection(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          title: 'Contact',
          subtitle: "Let's build something together.",
        ),
        ContactRow(
          icon: const Icon(Icons.mail_outline_rounded),
          title: 'Email',
          value: ProfileData.email,
          url: ProfileData.emailUrl,
          accent: theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        ContactRow(
          icon: const Icon(Icons.phone_outlined),
          title: 'Phone',
          value: ProfileData.phone,
          url: ProfileData.phoneUrl,
          accent: theme.colorScheme.secondary,
        ),
        const SizedBox(height: 12),
        ContactRow(
          icon: const Icon(Icons.code_rounded, size: 20),
          title: 'GitHub',
          value: ProfileData.githubLabel,
          url: ProfileData.githubUrl,
          accent: theme.colorScheme.tertiary,
        ),
      ],
    );
  }

  Widget _footer(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Column(
      children: [
        Divider(color: colorScheme.outlineVariant),
        const SizedBox(height: 16),
        Text(
          '© 2026 Saron Anbesaw. Built with Flutter.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// A small pill used to show a count next to a section title.
class _CountPill extends StatelessWidget {
  const _CountPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppTheme.pillRadius),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.22)),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.primary,
        ),
      ),
    );
  }
}
