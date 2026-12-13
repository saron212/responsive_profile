import '../models/project_model.dart';

/// All of the hardcoded information used by the portfolio.
///
/// Keeping the data in one place means the widgets stay reusable: if the
/// content changes, we only edit this file instead of every screen.
class ProfileData {
  // Private constructor so this class is only used as a container of data.
  ProfileData._();

  static const String fullName = 'Saron Anbesaw';
  static const String professionalTitle = 'Software Engineering Student';
  static const String roles = 'Full-Stack Web Developer | Mobile App Developer';
  static const List<String> roleList = <String>[
    'Full-Stack Web Developer',
    'Mobile App Developer',
  ];

  static const String profileImagePath = 'assets/images/profile.jpg';

  static const String about =
      "I'm a Software Engineering student and aspiring software developer "
      'with a strong interest in full-stack web and mobile application '
      'development. I enjoy transforming ideas into functional applications, '
      'solving real-world problems through code, and continuously exploring '
      'technologies that help me grow as a developer.';

  // Contact details.
  static const String email = 'saron.anbesaw1@gmail.com';
  static const String emailUrl = 'mailto:saron.anbesaw1@gmail.com';
  static const String phone = '+251 970919207';
  static const String phoneUrl = 'tel:+251970919207';
  static const String githubUrl = 'https://github.com/saron212';
  static const String githubLabel = 'github.com/saron212';

  /// All 11 skills, each listed exactly once, in presentation order.
  static const List<String> skills = [
    // Programming languages
    'Python',
    'C++',
    'Dart',
    'Flutter',
    'Java',
    // Web development
    'HTML5',
    'CSS',
    'JavaScript',
    'MySQL',
    // Tools and other skills
    'Git',
    'Problem Solving',
  ];

  /// The three real projects shown on the profile.
  static const List<Project> projects = [
    Project(
      title: 'Smart Inventory Management System',
      description:
          'A C++ console-based application for managing products, '
          'categories, suppliers, and sales transactions. It includes stock '
          'alerts, bulk discounts, transaction history, and inventory '
          'reporting.',
      category: 'C++',
      repositoryUrl: 'https://github.com/saron212/inventory_management_system',
    ),
    Project(
      title: 'Student Dashboard',
      description:
          'A Flutter-based university dashboard that brings academic '
          'information together in one place, including student statistics, '
          'courses, assignments, recent activities, and quick-access '
          'university services.',
      category: 'Flutter',
      repositoryUrl: 'https://github.com/saron212/student_dashboard',
    ),
    Project(
      title: 'Airline Operations and Booking Management System',
      description:
          'A web-based airline management system that supports flight '
          'searching, passenger bookings and cancellations, and airline staff '
          'operations, including flight scheduling and crew assignments. '
          'My contribution focused on the passenger booking flow.',
      category: 'HTML, CSS, JavaScript',
      repositoryUrl:
          'https://github.com/saron212/'
          'Airline-Operations-and-Booking-Management-system_project',
    ),
  ];
}
