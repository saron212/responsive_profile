import 'dart:js_interop';

extension type _Window(JSObject _) implements JSObject {
  external JSAny? open(JSString url, JSString target);
}

@JS('window')
external _Window get _window;

Future<bool> openExternalLink(String rawUrl) async {
  try {
    return _window.open(rawUrl.toJS, '_blank'.toJS) != null;
  } catch (_) {
    return false;
  }
}
