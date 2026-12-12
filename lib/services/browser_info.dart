// Page URL, user-agent, referrer and localStorage, with a no-op fallback so
// the same code compiles for `flutter test` on the VM.
export 'browser_info_stub.dart' if (dart.library.js_interop) 'browser_info_web.dart';
