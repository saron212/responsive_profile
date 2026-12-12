import 'package:material_ui/material_ui.dart';

/// A consistent heading for each section of the profile.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            // Small accent bar that visually marks the start of a section.
            Container(
              width: 4,
              height: 22,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
          ],
        ),
      ),
    );
  }
}
