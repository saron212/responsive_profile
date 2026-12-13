import 'link_launcher_io.dart'
    if (dart.library.html) 'link_launcher_web.dart'
    as platform;

const Set<String> _supportedSchemes = <String>{
  'http',
  'https',
  'mailto',
  'tel',
};

/// Opens a web, email, or phone link using Flutter SDK capabilities only.
///
/// Returning a boolean (instead of throwing) lets the calling widget show a
/// friendly message if the platform cannot open the link.
Future<bool> openExternalLink(String rawUrl) {
  final Uri? uri = Uri.tryParse(rawUrl);
  if (uri == null || !_supportedSchemes.contains(uri.scheme)) {
    return Future<bool>.value(false);
  }
  return platform.openExternalLink(rawUrl);
}
