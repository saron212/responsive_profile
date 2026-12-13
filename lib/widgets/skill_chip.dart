// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/skill_visuals.dart';
import '../theme/app_theme.dart';

/// A compact, consistent card for one skill, including its brand icon.
class SkillChip extends StatelessWidget {
  const SkillChip({super.key, required this.skill});

  final String skill;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final bool isDark = theme.brightness == Brightness.dark;
    final SkillVisual visual = SkillVisuals.of(skill);

    return Semantics(
      label: '$skill skill',
      child: Container(
        width: 172,
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppTheme.smallRadius),
          border: Border.all(color: colorScheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: isDark ? 0.18 : 0.05),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: visual.color.withValues(alpha: isDark ? 0.22 : 0.13),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(visual.icon, size: 18, color: visual.color),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                skill,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
