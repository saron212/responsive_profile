import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// The header card that shows the profile picture, name, and roles.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.fullName,
    required this.title,
    required this.roles,
    required this.imagePath,
  });

  final String fullName;
  final String title;
  final String roles;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // On very narrow cards, stack the photo above the text.
        final bool isNarrow = constraints.maxWidth < 420;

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
              fullName,
              textAlign: isNarrow ? TextAlign.center : TextAlign.start,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: isNarrow ? TextAlign.center : TextAlign.start,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              roles,
              textAlign: isNarrow ? TextAlign.center : TextAlign.start,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        );

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            border: Border.all(color: colorScheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(alpha: 0.06),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: isNarrow
              ? Column(children: [photo, const SizedBox(height: 18), info])
              : Row(
                  children: [
                    photo,
                    const SizedBox(width: 24),
                    Expanded(child: info),
                  ],
                ),
        );
      },
    );
  }
}

/// The circular profile photograph with a subtle border and shadow.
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
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.15),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 52,
          backgroundColor: colorScheme.primaryContainer,
          backgroundImage: AssetImage(imagePath),
        ),
      ),
    );
  }
}
