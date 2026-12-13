// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/link_launcher.dart';

/// A modern, tappable contact row for email, phone, or a social profile.
class ContactRow extends StatelessWidget {
  const ContactRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
    required this.accent,
    this.onOpen,
  });

  final Widget icon;
  final String title;
  final String value;
  final String url;
  final Color accent;

  /// Optional callback used by tests or by a parent that wants to handle the
  /// link itself. When it is null the row opens the real URL.
  final VoidCallback? onOpen;

  Future<void> _handleTap(BuildContext context) async {
    if (onOpen != null) {
      onOpen!();
      return;
    }

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    final bool opened = await openExternalLink(url);
    if (!opened) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not open $title link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = theme.brightness == Brightness.dark;

    return Semantics(
      button: true,
      label: '$title: $value. Opens link.',
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleTap(context),
            borderRadius: BorderRadius.circular(AppTheme.smallRadius),
            child: Container(
              constraints: const BoxConstraints(minHeight: 72),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppTheme.smallRadius),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: isDark ? 0.22 : 0.13),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: IconTheme.merge(
                        data: IconThemeData(color: accent, size: 21),
                        child: icon,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
