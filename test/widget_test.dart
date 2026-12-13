// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:responsive_profile/data/profile_data.dart';
import 'package:responsive_profile/main.dart';
import 'package:responsive_profile/screens/profile_screen.dart';
import 'package:responsive_profile/theme/app_theme.dart';
import 'package:responsive_profile/utils/link_launcher.dart';
import 'package:responsive_profile/widgets/contact_row.dart';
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
  testWidgets('shows profile information, sections, and no About heading', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1100));

    // Profile header.
    expect(find.text(ProfileData.fullName), findsOneWidget);
    expect(find.text(ProfileData.professionalTitle), findsOneWidget);
    expect(find.text('Full-Stack Web Developer'), findsOneWidget);
    expect(find.text('Mobile App Developer'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);

    // The traditional About heading was removed, but the bio is still shown.
    expect(find.text('About'), findsNothing);
    expect(find.text(ProfileData.about), findsOneWidget);

    // The remaining section headings.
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
    await pumpProfileApp(tester, size: const Size(1200, 1100));

    final CircleAvatar avatar = tester.widget(find.byType(CircleAvatar));
    final AssetImage image = avatar.backgroundImage! as AssetImage;

    expect(image.assetName, 'assets/images/profile.jpg');
  });

  testWidgets('shows all 11 skills in a horizontal Wrap row', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1100));

    final List<SkillChip> chips = tester
        .widgetList<SkillChip>(find.byType(SkillChip))
        .toList();

    expect(chips.length, 11);
    expect(ProfileData.skills.toSet().length, 11);
    expect(
      chips.map((SkillChip chip) => chip.skill).toList(),
      ProfileData.skills,
    );

    // Wrap is still the required layout widget for the skills.
    expect(find.byKey(const Key('skills-wrap')), findsOneWidget);
    expect(tester.widget(find.byKey(const Key('skills-wrap'))), isA<Wrap>());

    // The Wrap lives inside a horizontal scroll view.
    final SingleChildScrollView scroll = tester.widget(
      find.byKey(const Key('skills-scroll')),
    );
    expect(scroll.scrollDirection, Axis.horizontal);

    final Set<double> skillRowTops = <double>{
      for (int index = 0; index < 11; index++)
        tester.getTopLeft(find.byType(SkillChip).at(index)).dy,
    };
    expect(skillRowTops.length, 1);
  });

  testWidgets('shows the three projects in a horizontal scroll row', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1100));

    final List<ProjectCard> cards = tester
        .widgetList<ProjectCard>(find.byType(ProjectCard))
        .toList();

    expect(cards.length, 3);
    expect(
      cards.map((ProjectCard card) => card.project.title).toList(),
      ProfileData.projects.map((project) => project.title).toList(),
    );
    expect(
      cards.map((ProjectCard card) => card.project.repositoryUrl).toList(),
      ProfileData.projects.map((project) => project.repositoryUrl).toList(),
    );

    final SingleChildScrollView scroll = tester.widget(
      find.byKey(const Key('projects-scroll')),
    );
    expect(scroll.scrollDirection, Axis.horizontal);

    // Every project card has a repository button.
    expect(find.text('View repository'), findsNWidgets(3));
  });

  testWidgets('narrow screens use a single vertical scrolling column', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(400, 800));

    expect(find.byKey(const Key('narrow-layout')), findsOneWidget);
    expect(find.byKey(const Key('wide-columns')), findsNothing);
    expect(
      tester.widget(find.byKey(const Key('narrow-layout'))),
      isA<ListView>(),
    );

    // The page scrolls vertically without overflow errors.
    await tester.drag(
      find.byKey(const Key('narrow-layout')),
      const Offset(0, -1400),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    // Skills stay in one horizontal row and can be scrolled sideways.
    expect(find.byKey(const Key('skills-scroll')), findsOneWidget);
    expect(tester.widget(find.byKey(const Key('skills-wrap'))), isA<Wrap>());
    expect(
      tester
          .widget<SingleChildScrollView>(find.byKey(const Key('skills-scroll')))
          .scrollDirection,
      Axis.horizontal,
    );
    expect(find.byType(SkillChip), findsNWidgets(11));
    expect(
      tester.getSize(find.byKey(const Key('skills-wrap'))).width,
      greaterThan(400),
    );
    final Set<double> skillRowTops = <double>{
      for (int index = 0; index < 11; index++)
        tester.getTopLeft(find.byType(SkillChip).at(index)).dy,
    };
    expect(skillRowTops.length, 1);

    final Finder skillsScrollable = find.descendant(
      of: find.byKey(const Key('skills-scroll')),
      matching: find.byType(Scrollable),
    );
    final ScrollableState skillScrollState = tester.state(skillsScrollable);
    expect(skillScrollState.position.pixels, 0);
    await tester.drag(
      find.byKey(const Key('skills-scroll')),
      const Offset(-300, 0),
    );
    await tester.pumpAndSettle();
    expect(skillScrollState.position.pixels, greaterThan(0));
    expect(tester.takeException(), isNull);

    // Projects remain horizontally scrollable.
    expect(
      tester
          .widget<SingleChildScrollView>(
            find.byKey(const Key('projects-scroll')),
          )
          .scrollDirection,
      Axis.horizontal,
    );

    final Finder verticalScrollable = find
        .descendant(
          of: find.byKey(const Key('narrow-layout')),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Contact'),
      400,
      scrollable: verticalScrollable,
    );
    await tester.pumpAndSettle();

    expect(find.text('Contact'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wide screens use a centered two-column layout', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1100));

    expect(find.byKey(const Key('wide-layout')), findsOneWidget);
    expect(find.byKey(const Key('wide-columns')), findsOneWidget);
    expect(find.byKey(const Key('narrow-layout')), findsNothing);
    expect(
      tester.widget(find.byKey(const Key('wide-layout'))),
      isA<SingleChildScrollView>(),
    );
    expect(tester.widget(find.byKey(const Key('wide-columns'))), isA<Row>());

    expect(tester.takeException(), isNull);
    expect(find.byType(ProjectCard), findsNWidgets(3));
  });

  testWidgets('theme toggle switches between light and dark themes', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1100));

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

  testWidgets('provides semantic labels for key elements', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();

    await pumpProfileApp(tester, size: const Size(1200, 1100));

    expect(
      find.bySemanticsLabel('Profile photograph of Saron Anbesaw'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Switch to dark theme'), findsOneWidget);
    expect(find.bySemanticsLabel('Skills'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Open GitHub repository for')),
      findsNWidgets(3),
    );
    expect(
      find.bySemanticsLabel('Email: saron.anbesaw1@gmail.com. Opens link.'),
      findsOneWidget,
    );

    handle.dispose();
  });

  testWidgets('shows the empty state when there are no projects', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1100);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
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

  testWidgets('project card opens an injected repository callback', (
    WidgetTester tester,
  ) async {
    bool opened = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Center(
            child: ProjectCard(
              project: ProfileData.projects.first,
              onOpenRepository: () => opened = true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('View repository'));
    await tester.pumpAndSettle();

    expect(opened, isTrue);
  });

  testWidgets('contact row opens an injected link callback', (
    WidgetTester tester,
  ) async {
    bool opened = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Center(
            child: ContactRow(
              icon: const Icon(Icons.mail_outline_rounded),
              title: 'Email',
              value: ProfileData.email,
              url: ProfileData.emailUrl,
              accent: const Color(0xFF6366F1),
              onOpen: () => opened = true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Email'));
    await tester.pumpAndSettle();

    expect(opened, isTrue);
  });

  testWidgets('narrow hero actions stay side by side without overflow', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(320, 800));

    final Finder viewProjects = find.widgetWithText(
      FilledButton,
      'View projects',
    );
    final Finder github = find.widgetWithText(OutlinedButton, 'GitHub');

    expect(viewProjects, findsOneWidget);
    expect(github, findsOneWidget);

    final Rect viewProjectsRect = tester.getRect(viewProjects);
    final Rect githubRect = tester.getRect(github);

    expect(githubRect.left, greaterThan(viewProjectsRect.right));
    expect(
      githubRect.center.dy,
      moreOrLessEquals(viewProjectsRect.center.dy, epsilon: 0.5),
    );
    expect(viewProjectsRect.left, greaterThanOrEqualTo(0));
    expect(githubRect.right, lessThanOrEqualTo(320));
    expect(viewProjectsRect.height, greaterThanOrEqualTo(48));
    expect(githubRect.height, greaterThanOrEqualTo(48));
    expect(tester.takeException(), isNull);
  });

  testWidgets('interactive controls meet the 48x48 touch target', (
    WidgetTester tester,
  ) async {
    await pumpProfileApp(tester, size: const Size(1200, 1200));

    final Size toggleSize = tester.getSize(find.byType(IconButton));
    expect(toggleSize.width, greaterThanOrEqualTo(48));
    expect(toggleSize.height, greaterThanOrEqualTo(48));

    final Finder outlinedButtons = find.byType(OutlinedButton);
    for (int index = 0; index < outlinedButtons.evaluate().length; index++) {
      final Size size = tester.getSize(outlinedButtons.at(index));
      expect(size.height, greaterThanOrEqualTo(48));
    }

    final Finder contactRows = find.byType(ContactRow);
    for (int index = 0; index < contactRows.evaluate().length; index++) {
      final Size size = tester.getSize(contactRows.at(index));
      expect(size.height, greaterThanOrEqualTo(48));
    }
  });

  test('links point to the real destinations', () {
    expect(ProfileData.githubUrl, 'https://github.com/saron212');
    expect(ProfileData.emailUrl, 'mailto:saron.anbesaw1@gmail.com');
    expect(ProfileData.phoneUrl, 'tel:+251970919207');
    expect(
      ProfileData.projects.map((project) => project.repositoryUrl).toList(),
      <String>[
        'https://github.com/saron212/inventory_management_system',
        'https://github.com/saron212/student_dashboard',
        'https://github.com/saron212/'
            'Airline-Operations-and-Booking-Management-system_project',
      ],
    );
  });

  test('rejects unsupported external link schemes', () async {
    expect(await openExternalLink('ftp://example.com'), isFalse);
    expect(await openExternalLink('javascript:alert(1)'), isFalse);
  });
}
