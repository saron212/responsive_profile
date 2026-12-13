import 'package:flutter/services.dart';

const MethodChannel _channel = MethodChannel('responsive_profile/links');

Future<bool> openExternalLink(String rawUrl) async {
  try {
    final bool? opened = await _channel.invokeMethod<bool>(
      'openUrl',
      <String, String>{'url': rawUrl},
    );
    return opened ?? false;
  } catch (_) {
    return false;
  }
}
