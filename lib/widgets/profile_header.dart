// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The hero card that introduces the developer.
///
/// The photo stays prominent and circular, while the surrounding layout
/// switches between stacked and side-by-side depending on available width.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.fullName,
    required this.title,
    required this.roles,
    required this.imagePath,
    required this.onViewProjects,
    required this.onOpenGithub,
  });

  final String fullName;
  final String title;
  final List<String> roles;
  final String imagePath;
  final VoidCallback onViewProjects;
  final VoidCallback onOpenGithub;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Stack the photo above the text on narrow cards.
        final bool isNarrow = constraints.maxWidth < 680;

        final Widget photo = _ProfilePhoto(
          imagePath: imagePath,
          fullName: fullName,
        );

        final Widget info = Column(
          crossAxisAlignment: isNarrow
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'HELLO, I AM',
              textAlign: isNarrow ? TextAlign.center : TextAlign.start,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.primary,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              fullName,
              textAlign: isNarrow ? TextAlign.center : TextAlign.start,
              style:
                  (isNarrow
                          ? theme.textTheme.headlineMedium
                          : theme.textTheme.displaySmall)
                      ?.copyWith(color: colorScheme.onSurface),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.school_outlined,
                  size: 18,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    title,
                    textAlign: isNarrow ? TextAlign.center : TextAlign.start,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Semantics(
              container: true,
              label: 'Roles: ${roles.join(', ')}',
              child: ExcludeSemantics(
                child: Wrap(
                  alignment: isNarrow
                      ? WrapAlignment.center
                      : WrapAlignment.start,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final String role in roles) _RolePill(role: role),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _AvailabilityBadge(),
            const SizedBox(height: 22),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                // Keep both actions on one line. Each button gets half of the
                // available width, and its label scales down only when needed.
                final bool compact = constraints.maxWidth < 260;
                final EdgeInsets padding = EdgeInsets.symmetric(
                  horizontal: compact ? 8 : 12,
                  vertical: 14,
                );

                return ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 340),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: onViewProjects,
                          style: FilledButton.styleFrom(padding: padding),
                          icon: const Icon(Icons.grid_view_rounded, size: 18),
                          label: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text('View projects'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onOpenGithub,
                          style: OutlinedButton.styleFrom(padding: padding),
                          icon: const Icon(Icons.code_rounded, size: 18),
                          label: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text('GitHub'),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );

        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: EdgeInsets.all(isNarrow ? 24 : 34),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppTheme.cardGradient(theme.brightness),
            ),
            borderRadius: BorderRadius.circular(AppTheme.cardRadius + 4),
            border: Border.all(
              color: colorScheme.primary.withValues(
                alpha: isDark ? 0.30 : 0.14,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(
                  alpha: isDark ? 0.20 : 0.10,
                ),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: isNarrow
              ? Column(children: [photo, const SizedBox(height: 24), info])
              : Row(
                  children: [
                    photo,
                    const SizedBox(width: 36),
                    Expanded(child: info),
                  ],
                ),
        );
      },
    );
  }
}

/// The circular profile photograph with a gradient ring.
class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.imagePath, required this.fullName});

  final String imagePath;
  final String fullName;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      image: true,
      label: 'Profile photograph of $fullName',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primary,
              colorScheme.tertiary,
              colorScheme.secondary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: 0.30),
              blurRadius: 34,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colorScheme.surface,
          ),
          child: CircleAvatar(
            radius: 62,
            backgroundColor: colorScheme.primaryContainer,
            backgroundImage: AssetImage(imagePath),
          ),
        ),
      ),
    );
  }
}

/// A small rounded label for one role.
class _RolePill extends StatelessWidget {
  const _RolePill({required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppTheme.pillRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Text(
        role,
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// A subtle green status badge.
class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFF22C55E),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            'Open to opportunities',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
