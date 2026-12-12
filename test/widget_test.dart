import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responsive_profile/data/profile_data.dart';
import 'package:responsive_profile/main.dart';
import 'package:responsive_profile/screens/profile_screen.dart';
import 'package:responsive_profile/widgets/empty_state.dart';
import 'package:responsive_profile/widgets/project_card.dart';
import 'package:responsive_profile/widgets/skill_chip.dart';

/// Gives the test a specific screen size, like a phone or a desktop window.
Future<void> pumpProfileApp(WidgetTester tester, {required Size size}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const ProfileApp());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the profile information and all five sections', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    // Profile header.
    expect(find.text(ProfileData.fullName), findsOneWidget);
    expect(find.text(ProfileData.professionalTitle), findsOneWidget);
    expect(find.text(ProfileData.roles), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);

    // Section headings.
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);

    // Contact information.
    expect(find.text(ProfileData.email), findsOneWidget);
    expect(find.text(ProfileData.phone), findsOneWidget);
    expect(find.text(ProfileData.githubLabel), findsOneWidget);
  });

  testWidgets('uses the copied profile photo asset', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    final CircleAvatar avatar = tester.widget(find.byType(CircleAvatar));
    final AssetImage image = avatar.backgroundImage! as AssetImage;

    expect(image.assetName, 'assets/images/profile.jpg');
  });

  testWidgets('shows all 11 skills exactly once', (WidgetTester tester) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    final List<SkillChip> chips = tester
        .widgetList<SkillChip>(find.byType(SkillChip))
        .toList();

    expect(chips.length, 11);
    expect(ProfileData.skills.toSet().length, 11);
    expect(
      chips.map((SkillChip chip) => chip.skill).toList(),
      ProfileData.skills,
    );
  });

  testWidgets('shows the three projects with their descriptions', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    final List<ProjectCard> cards = tester
        .widgetList<ProjectCard>(find.byType(ProjectCard))
        .toList();

    expect(cards.length, 3);
    expect(
      cards.map((ProjectCard card) => card.project.title).toList(),
      ProfileData.projects.map((project) => project.title).toList(),
    );
    expect(
      cards.map((ProjectCard card) => card.project.description).toList(),
      ProfileData.projects.map((project) => project.description).toList(),
    );
  });

  testWidgets('narrow screens use a scrollable single-column ListView', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(400, 800));

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsNothing);

    // Scroll down to make sure the screen scrolls without overflow errors.
    await tester.scrollUntilVisible(find.text('Contact'), 400);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Contact'), findsOneWidget);
  });

  testWidgets('wide screens use the centered two-column layout', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(find.byType(ListView), findsNothing);

    // Content is constrained and centered.
    expect(find.byType(ConstrainedBox), findsWidgets);

    expect(tester.takeException(), isNull);
    expect(find.byType(ProjectCard), findsNWidgets(3));
  });

  testWidgets('theme toggle switches between light and dark themes', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1000));

    // The app starts in light mode and shows a moon icon.
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    expect(find.byIcon(Icons.light_mode_rounded), findsNothing);

    // The theme toggle must be at least 48x48 logical pixels.
    final Size toggleSize = tester.getSize(find.byType(IconButton));
    expect(toggleSize.width, greaterThanOrEqualTo(48));
    expect(toggleSize.height, greaterThanOrEqualTo(48));

    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();

    final BuildContext context = tester.element(find.byType(ProfileScreen));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();

    final BuildContext lightContext = tester.element(
      find.byType(ProfileScreen),
    );
    expect(Theme.of(lightContext).brightness, Brightness.light);
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
  });

  testWidgets('provides semantic labels for the photo and theme toggle', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();

    await pumpProfileApp(tester, size: const Size(1200, 1000));

    expect(
      find.bySemanticsLabel('Profile photograph of Saron Anbesaw'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Switch to dark theme'), findsOneWidget);

    handle.dispose();
  });

  testWidgets('shows the empty state when there are no projects', (
    WidgetTester tester,
  ) async {
    // Use the wide layout, which builds every section at once.
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: ProfileScreen(
          isDarkMode: false,
          onToggleTheme: () {},
          projects: const [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(EmptyState), findsOneWidget);
    expect(find.text('No projects yet'), findsOneWidget);
    expect(find.byType(ProjectCard), findsNothing);
  });
}
