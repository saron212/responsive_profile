import 'package:material_ui/material_ui.dart';

import '../data/profile_data.dart';
import '../models/project_model.dart';

/// The first version of the profile screen.
///
/// Everything is written inline here so that the basic screen is easy to
/// understand. Later commits move these parts into reusable widgets.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Profile header.
          Center(
            child: CircleAvatar(
              radius: 56,
              backgroundImage: const AssetImage(ProfileData.profileImagePath),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            ProfileData.fullName,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            ProfileData.professionalTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ProfileData.roles,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),

          // About section.
          Text('About', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            ProfileData.about,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 28),

          // Skills section.
          Text('Skills', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final String skill in ProfileData.skills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    skill,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 28),

          // Projects section.
          Text('Projects', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final Project project in ProfileData.projects)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(project.title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        project.description,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        project.category,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.repositoryUrl,
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),

          // Contact section.
          Text('Contact', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          _contactRow(theme, Icons.email_outlined, 'Email', ProfileData.email),
          _contactRow(theme, Icons.phone_outlined, 'Phone', ProfileData.phone),
          _contactRow(
            theme,
            Icons.code_rounded,
            'GitHub',
            ProfileData.githubLabel,
          ),
        ],
      ),
    );
  }

  Widget _contactRow(
    ThemeData theme,
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.labelMedium),
              Text(value, style: theme.textTheme.bodyMedium),
            ],
          ),
        ],
      ),
    );
  }
}
