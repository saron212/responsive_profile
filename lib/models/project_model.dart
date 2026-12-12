/// A simple data model that describes one portfolio project.
///
/// The [ProjectCard] widget only needs these four values, so keeping the
/// model small and focused makes it easy to read and reuse.
class Project {
  const Project({
    required this.title,
    required this.description,
    required this.category,
    required this.repositoryUrl,
  });

  final String title;
  final String description;
  final String category;
  final String repositoryUrl;
}
