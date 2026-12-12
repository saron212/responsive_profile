import 'package:material_ui/material_ui.dart';

import 'screens/profile_screen.dart';

void main() {
  runApp(const ProfileApp());
}

/// Root widget of the application.
class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saron Anbesaw - Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
      ),
      home: const ProfileScreen(),
    );
  }
}
