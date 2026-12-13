// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfileApp());
}

/// Root widget of the application.
///
/// It is a [StatefulWidget] because it owns the selected theme. Calling
/// `setState` immediately rebuilds the [MaterialApp] with the new theme.
class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  // The app starts in light mode and the user can switch to dark mode.
  ThemeMode _themeMode = ThemeMode.light;

  bool get _isDarkMode => _themeMode == ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _isDarkMode ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saron Anbesaw | Software Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      themeAnimationDuration: const Duration(milliseconds: 350),
      themeAnimationCurve: Curves.easeOutCubic,
      home: ProfileScreen(isDarkMode: _isDarkMode, onToggleTheme: _toggleTheme),
    );
  }
}
