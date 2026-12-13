// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// The icon and brand colour used to represent one skill.
class SkillVisual {
  const SkillVisual(this.icon, this.color);

  final IconData icon;
  final Color color;
}

/// Keeps the skill icons and brand colours in one place.
///
/// The data files only store skill names, so this presentation layer decides
/// how each skill should look. Unknown skills fall back to a code icon.
class SkillVisuals {
  SkillVisuals._();

  static const SkillVisual _fallback = SkillVisual(
    Icons.code_rounded,
    Color(0xFF6366F1),
  );

  static const Map<String, SkillVisual> _visuals = <String, SkillVisual>{
    'Python': SkillVisual(Icons.terminal_rounded, Color(0xFF3776AB)),
    'C++': SkillVisual(Icons.memory_rounded, Color(0xFF00599C)),
    'Dart': SkillVisual(Icons.code_rounded, Color(0xFF0175C2)),
    'Flutter': SkillVisual(Icons.flutter_dash_rounded, Color(0xFF02569B)),
    'Java': SkillVisual(Icons.coffee_rounded, Color(0xFFE76F00)),
    'HTML5': SkillVisual(Icons.html_rounded, Color(0xFFE34F26)),
    'CSS': SkillVisual(Icons.css_rounded, Color(0xFF1572B6)),
    'JavaScript': SkillVisual(Icons.javascript_rounded, Color(0xFFD97706)),
    'MySQL': SkillVisual(Icons.storage_rounded, Color(0xFF4479A1)),
    'Git': SkillVisual(Icons.account_tree_rounded, Color(0xFFF05032)),
    'Problem Solving': SkillVisual(Icons.lightbulb_rounded, Color(0xFF8B5CF6)),
  };

  static SkillVisual of(String skill) => _visuals[skill] ?? _fallback;
}
