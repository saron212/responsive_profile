# Responsive Profile Screen

A single-screen Flutter portfolio application for **Saron Anbesaw**, originally built as the BeXpert Week 3 assignment and refreshed with a modern developer-portfolio design.

## About

Responsive Profile Screen is a single-screen Flutter portfolio for Saron Anbesaw that presents a hero profile header, personal introduction, skills, selected projects, and contact information in one vertically scrollable screen. The refreshed design keeps the gradient hero, circular profile photo, role pills, and clear calls to action while adapting from a single-column phone layout to a centered two-column wide layout. Material 3 light and dark themes, smooth animations, reusable widgets, real contact links, and accessibility support are included.

## Screenshots

These are genuine screenshots captured from the final release web build at a **430 x 932 px** narrow viewport (device pixel ratio 2) and a **1440 x 900 px** desktop viewport (device pixel ratio 1.5).

### Narrow layout (phone)

| Light mode - top | Dark mode - top |
| --- | --- |
| ![Light mode - narrow layout](screenshots/light_phone.png) | ![Dark mode - narrow layout](screenshots/dark_phone.png) |

| Light mode - skills and projects | Dark mode - skills and projects |
| --- | --- |
| ![Light mode - scrolled skills and projects](<screenshots/Light mode - skills and projects.jpg>) | ![Dark mode - scrolled skills and projects](<screenshots/Dark mode - skills and projects.jpg>) |

### Wide layout (tablet / desktop)

| Light mode | Dark mode |
| --- | --- |
| ![Light mode - wide layout](screenshots/light_wide.png) | ![Dark mode - wide layout](screenshots/dark_wide.png) |

## Design Highlights

- **Hero header:** gradient ring around the circular photo, "HELLO, I AM" eyebrow, name, professional title, role pills, availability badge, and side-by-side "View projects" / "GitHub" actions.
- **Borderless introduction:** the traditional "About" heading is intentionally removed, while the original biography is preserved word for word.
- **Responsive skills:** the required `Wrap` sits inside a horizontal `SingleChildScrollView`, so all 11 chips stay in one sideways-scrollable row on phones and wider screens.
- **Horizontal projects:** fixed-size project cards with category-colored accents, built-in Material icons, descriptions, category tags, and working "View repository" buttons.
- **Clickable contact rows:** email, phone, and GitHub rows open the correct destinations through an SDK-only link bridge.
- **Theme toggle:** a 48 x 48 `IconButton` with an animated sun/moon icon switches the entire app between light and dark themes.
- **Responsive shell:** a single `ListView` below 600 logical pixels and a centered, two-column layout above 600.

## Widgets and Concepts Used

- `MaterialApp`, `ThemeData`, `ColorScheme`, `TextTheme`
- Material 3 (`useMaterial3: true`) with separate light and dark themes
- `LayoutBuilder` and the 600 logical-pixel responsive breakpoint
- `Wrap` for skill chips inside a horizontal `SingleChildScrollView`; all chips remain in one row
- `ListView` for the narrow vertical page; `SingleChildScrollView` for the wide page and horizontal rows
- `Card`, `Container`, `Column`, `Row`, `SizedBox`, `Stack`, `Positioned`
- `ConstrainedBox`, `Expanded`, and `FittedBox` for the narrow hero actions
- `CircleAvatar` for the circular profile photograph, wrapped in a gradient ring
- Built-in Material icons (`Icons.*`) for skills, projects, and GitHub actions
- `IconButton` with `AnimatedSwitcher` for the theme toggle
- `AnimatedContainer` for smooth theme-related color transitions
- `StatefulWidget` + `setState` for instant theme switching
- `Semantics` and `ExcludeSemantics` for meaningful accessibility labels
- `MethodChannel` with an Android intent bridge and `window.open` on the web for external links
- Minimum 48 x 48 touch targets for the theme toggle and buttons
- Reusable widgets: `ProfileHeader`, `SkillChip`, `ProjectCard`, `ContactRow`, `SectionTitle`, `EmptyState`, `PortfolioBackground`
- Hardcoded content separated into `lib/data/profile_data.dart`
- Material icon and brand-color mapping in `lib/data/skill_visuals.dart`
- SDK-only link-opening helper in `lib/utils/link_launcher.dart`
- Asset image registered in `pubspec.yaml` and stored at `assets/images/profile.jpg`

## Responsive Layout

The application uses `LayoutBuilder` to read the available width:

- **Below 600 px:** a single-column `ListView`. The hero header keeps its two action buttons on one line, followed by the introduction, a horizontal skills row, projects, and contact sections. Skills and projects scroll sideways, while the page scrolls vertically without overflow.
- **600 px and above:** a centered layout with a maximum content width of 1150 px. The hero spans the full width, followed by a two-column row with the introduction and a horizontal skills row on the left and contact details on the right. Projects span the full width below the row.

## Light and Dark Themes

- `lib/theme/app_theme.dart` defines `AppTheme.light` and `AppTheme.dark`.
- Both themes are generated from the indigo accent color `#6366F1`.
- The theme includes gradient backgrounds and glows, soft cards with a 24 px radius, rounded controls, and a tuned text theme.
- `ProfileApp` is a `StatefulWidget` that stores the selected `ThemeMode` and updates it with `setState`.
- The AppBar theme toggle switches between the sun and moon icons with a rotation/fade animation, and the whole application changes immediately.
- The theme transition uses a 350 ms ease-out animation.

## Project Structure

```text
responsive_profile/
  lib/
    main.dart                     # App entry point and theme state
    data/
      profile_data.dart           # Profile, skills, projects, and contact data
      skill_visuals.dart          # Skill icons and brand colors
    models/
      project_model.dart          # Project data model
    screens/
      profile_screen.dart         # Responsive single screen
    utils/
      link_launcher.dart          # SDK-only external link API
      link_launcher_io.dart       # Android MethodChannel intent bridge
      link_launcher_web.dart      # Web window.open bridge
    widgets/
      contact_row.dart
      empty_state.dart
      portfolio_background.dart
      profile_header.dart
      project_card.dart
      section_title.dart
      skill_chip.dart
    theme/
      app_theme.dart              # Light and dark ThemeData
  assets/
    images/
      profile.jpg                 # Profile photograph
  screenshots/                    # Genuine light/dark, narrow/wide screenshots
  test/
    widget_test.dart              # Widget, layout, theme, and accessibility tests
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

To regenerate the screenshots on this machine, build the web release locally and serve it:

```bash
flutter build web --release
python -m http.server 8094 --directory build/web
```

The included screenshots were captured from this build with headless Chrome at **430 x 932** (DPR 2) and **1440 x 900** (DPR 1.5). If the font-subset step is blocked by Windows Application Control, use `--no-tree-shake-icons` while still producing a working release build.

## Verification

- `flutter analyze`: no issues found.
- `flutter test`: all 15 tests pass, covering content, the removed About heading, all 11 skills in one horizontal row, horizontal skill scrolling, the three projects, narrow/wide layouts, side-by-side narrow hero actions without overflow, the theme toggle, semantics, the empty state, injected link callbacks, 48 x 48 touch targets, the real link destinations, and unsupported link-scheme rejection.
- `flutter build apk --debug`: succeeds.
- `flutter build web --release`: succeeds.
- The final release build was used to regenerate the screenshots above.

## Notes

- The app imports Material UI from the Flutter SDK (`package:flutter/material.dart`) and uses only `flutter` and `flutter_test` as direct dependencies; both are SDK packages.
- Flutter 3.50 marks `package:flutter/material.dart` as deprecated in favor of the separately hosted `material_ui` package. Because the assignment requires SDK-only packages, the app keeps the SDK library and suppresses only the import-level deprecation notice.
- No third-party runtime packages are used. External links use Flutter's `MethodChannel` with a small Android intent bridge on Android and `window.open` through `dart:js_interop` on the web.
- The remaining transitive packages in `pubspec.lock` are pinned by `flutter` and `flutter_test`; they are official Flutter/Dart ecosystem packages, not app-selected third-party packages.
- If a platform has no handler for an email, phone, or web link, the UI keeps the contact information visible and shows a friendly fallback message.
- The email, phone, GitHub profile, and project repository links all point to real destinations.
