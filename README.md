# Responsive Profile Screen

A single-screen Flutter portfolio application for **Saron Anbesaw**, built as the BeXpert Week 3 assignment.

## About

Responsive Profile Screen is a polished, single-screen Flutter portfolio that presents a profile header, biography, skills, projects, and contact information in one place. The layout is fully responsive: it uses a single scrolling column on narrow screens and a centered two-column layout on wider screens. A complete Material 3 light/dark theme system, a working theme toggle, reusable widgets, and accessibility support are included.

## Screenshots

Screenshots were captured from the running application at a **430 px** narrow viewport and a **1200 px** wide viewport.

### Narrow layout (phone)

| Light mode | Dark mode |
| --- | --- |
| ![Light mode - narrow layout](screenshots/light_phone.png) | ![Dark mode - narrow layout](screenshots/dark_phone.png) |

### Wide layout (tablet / desktop)

| Light mode | Dark mode |
| --- | --- |
| ![Light mode - wide layout](screenshots/light_wide.png) | ![Dark mode - wide layout](screenshots/dark_wide.png) |

## Widgets and Concepts Used

- `MaterialApp`, `ThemeData`, `ColorScheme`, `TextTheme`
- Material 3 (`useMaterial3: true`) with separate light and dark themes
- `LayoutBuilder` and the 600 logical-pixel responsive breakpoint
- `Wrap` for skill chips that move to new lines automatically
- `Card`, `Container`, `Column`, `Row`, `ListView`, `SingleChildScrollView`
- `CircleAvatar` for the circular profile photograph
- `IconButton` with `AnimatedSwitcher` for the sun/moon theme toggle
- `AnimatedContainer` for smooth theme-related colour transitions
- `StatefulWidget` + `setState` for instant theme switching
- `Semantics` and `ExcludeSemantics` for meaningful accessibility labels
- Minimum 48 x 48 touch target for the theme toggle
- Reusable widgets: `ProfileHeader`, `SkillChip`, `ProjectCard`, `ContactRow`, `SectionTitle`, `EmptyState`
- Hardcoded data separated into `lib/data/profile_data.dart`
- Asset image registered in `pubspec.yaml` and stored at `assets/images/profile.jpg`

## Responsive Layout

The application uses `LayoutBuilder` to read the available width:

- **Below 600 px:** a single-column `ListView`. The profile header is at the top, followed by About, Skills, Projects, and Contact. The page scrolls vertically with no horizontal overflow.
- **600 px and above:** a centered two-column layout with a maximum content width of 1100 px. The left column contains the profile header, About, and Skills; the right column contains Projects and Contact.

## Light and Dark Themes

- `lib/theme/app_theme.dart` defines `AppTheme.light` and `AppTheme.dark`.
- Both themes are generated from one accent colour (`#4F46E5`) with `ColorScheme.fromSeed`.
- A shared `TextTheme` keeps typography consistent in both modes.
- `ProfileApp` is a `StatefulWidget` that stores the selected `ThemeMode` and updates it with `setState`.
- The `AppBar` theme toggle switches between the sun and moon icons using `AnimatedSwitcher`, so the whole application changes immediately.

## Project Structure

```text
responsive_profile/
  lib/
    main.dart                     # App entry point and theme state
    data/
      profile_data.dart           # Hardcoded profile, skills, projects, contact data
    models/
      project_model.dart          # Project data model
    screens/
      profile_screen.dart         # Responsive single screen
    widgets/
      profile_header.dart
      skill_chip.dart
      project_card.dart
      contact_row.dart
      section_title.dart
      empty_state.dart
    theme/
      app_theme.dart              # Light and dark ThemeData
  assets/
    images/
      profile.jpg                 # Profile photograph
  screenshots/                    # Genuine app screenshots (light/dark, narrow/wide)
  test/
    widget_test.dart              # Widget, theme, responsive, and empty-state tests
  pubspec.yaml
  README.md
```

## How to Run

```bash
flutter pub get
flutter run
```

To verify the project:

```bash
flutter analyze
flutter test
```

## Notes

This project uses Flutter's official Material library. On Flutter 3.50, `package:flutter/material.dart` is deprecated in favour of `package:material_ui/material_ui.dart`, which is the dependency already used by the official Flutter project template. No third-party packages are used.
