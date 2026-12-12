import 'package:material_ui/material_ui.dart';

import '../data/profile_data.dart';
import '../models/project_model.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_row.dart';
import '../widgets/empty_state.dart';
import '../widgets/profile_header.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_chip.dart';

/// The single screen of the application.
///
/// It receives the current theme state and a callback so that the theme can be
/// toggled from the AppBar. The [projects] parameter defaults to the real
/// project list and can be replaced with an empty list to show the empty state.
class ProfileScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
        actions: [
          Semantics(
            button: true,
            label: isDarkMode
                ? 'Switch to light theme'
                : 'Switch to dark theme',
            child: IconButton(
              tooltip: isDarkMode
                  ? 'Switch to light theme'
                  : 'Switch to dark theme',
              onPressed: onToggleTheme,
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return RotationTransition(
                    turns: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: Icon(
                  isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  key: ValueKey<bool>(isDarkMode),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          // Below 600 logical pixels we use a single scrolling column.
          if (constraints.maxWidth < breakpoint) {
            return _buildNarrowLayout(context);
          }
          return _buildWideLayout(context);
        },
      ),
    );
  }

  Widget _buildNarrowLayout(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      children: [
        _profileHeader(),
        const SizedBox(height: 28),
        _aboutSection(context),
        const SizedBox(height: 28),
        _skillsSection(context),
        const SizedBox(height: 28),
        _projectsSection(context),
        const SizedBox(height: 28),
        _contactSection(context),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildWideLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppTheme.maxContentWidth),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left column: profile, about, and skills.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _profileHeader(),
                    const SizedBox(height: 28),
                    _aboutSection(context),
                    const SizedBox(height: 28),
                    _skillsSection(context),
                  ],
                ),
              ),
              const SizedBox(width: 28),
              // Right column: projects and contact information.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _projectsSection(context),
                    const SizedBox(height: 28),
                    _contactSection(context),
                  ],
                ),
              ),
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
      roles: ProfileData.roles,
      imagePath: ProfileData.profileImagePath,
    );
  }

  Widget _aboutSection(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'About'),
        Text(
          ProfileData.about,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _skillsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Skills'),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final String skill in ProfileData.skills)
              SkillChip(skill: skill),
          ],
        ),
      ],
    );
  }

  Widget _projectsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Projects'),
        if (projects.isEmpty)
          const EmptyState()
        else
          Column(
            children: [
              for (final Project project in projects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: ProjectCard(project: project),
                ),
            ],
          ),
      ],
    );
  }

  Widget _contactSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Contact'),
        ContactRow(
          icon: Icons.email_outlined,
          title: 'Email',
          value: ProfileData.email,
        ),
        const SizedBox(height: 10),
        ContactRow(
          icon: Icons.phone_outlined,
          title: 'Phone',
          value: ProfileData.phone,
        ),
        const SizedBox(height: 10),
        ContactRow(
          icon: Icons.code_rounded,
          title: 'GitHub',
          value: ProfileData.githubLabel,
        ),
      ],
    );
  }
}
