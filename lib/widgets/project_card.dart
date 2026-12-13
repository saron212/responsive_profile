// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/project_model.dart';
import '../theme/app_theme.dart';
import '../utils/link_launcher.dart';

/// A fixed-size project card used inside the horizontal projects row.
class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    this.width = 320,
    this.height = 378,
    this.onOpenRepository,
  });

  final Project project;
  final double width;
  final double height;

  /// Optional callback used by tests or by a parent that wants to handle the
  /// link itself. When it is null the card opens the real GitHub URL.
  final VoidCallback? onOpenRepository;

  Future<void> _openRepository(BuildContext context) async {
    if (onOpenRepository != null) {
      onOpenRepository!();
      return;
    }

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final bool opened = await openExternalLink(project.repositoryUrl);
    if (!opened) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not open the repository link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final _ProjectVisual visual = _visualFor(project.category);

    return SizedBox(
      width: width,
      height: height,
      child: Card(
        child: InkWell(
          onTap: () => _openRepository(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // A slim category-coloured strip gives each card an identity.
              Container(
                height: 5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      visual.color,
                      visual.color.withValues(alpha: 0.35),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: visual.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Icon(
                            visual.icon,
                            size: 20,
                            color: visual.color,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        project.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      _CategoryTag(
                        category: project.category,
                        color: visual.color,
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Text(
                          project.description,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Semantics(
                        button: true,
                        label: 'Open GitHub repository for ${project.title}',
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _openRepository(context),
                            icon: const Icon(Icons.code_rounded, size: 16),
                            label: const Text('View repository'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Picks a recognisable icon and brand colour for a project category.
_ProjectVisual _visualFor(String category) {
  final String value = category.toLowerCase();

  if (value.contains('flutter')) {
    return const _ProjectVisual(Icons.flutter_dash_rounded, Color(0xFF02569B));
  }
  if (value.contains('html') ||
      value.contains('css') ||
      value.contains('javascript')) {
    return const _ProjectVisual(Icons.html_rounded, Color(0xFFE34F26));
  }
  return const _ProjectVisual(Icons.code_rounded, Color(0xFF00599C));
}

class _ProjectVisual {
  const _ProjectVisual(this.icon, this.color);

  final IconData icon;
  final Color color;
}

/// A small coloured tag that shows the project category.
class _CategoryTag extends StatelessWidget {
  const _CategoryTag({required this.category, required this.color});

  final String category;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppTheme.pillRadius),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Text(
        category,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
