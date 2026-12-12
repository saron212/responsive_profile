import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responsive_profile/main.dart';

void main() {
  testWidgets('shows the basic profile information', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProfileApp());
    await tester.pumpAndSettle();

    expect(find.text('Saron Anbesaw'), findsOneWidget);
    expect(find.text('Software Engineering Student'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Python'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
  });
}
