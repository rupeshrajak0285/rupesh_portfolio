import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Sends the contact-form alert through EmailJS (https://www.emailjs.com) from
/// the browser, so no backend / Blaze plan is needed.
///
/// Configured at build time, never committed:
/// ```sh
/// flutter build web --release \
///   --dart-define=EMAILJS_SERVICE_ID=service_xxx \
///   --dart-define=EMAILJS_TEMPLATE_ID=template_xxx \
///   --dart-define=EMAILJS_PUBLIC_KEY=XXXXXXXX
/// ```
/// The public key is meant to be shipped to browsers; restrict it to the site
/// domain in EmailJS → Account → Security ("Allowed origins").
class EmailJsService {
  EmailJsService._();
  static final EmailJsService instance = EmailJsService._();

  static const String serviceId = String.fromEnvironment('EMAILJS_SERVICE_ID');
  static const String templateId = String.fromEnvironment('EMAILJS_TEMPLATE_ID');
  static const String publicKey = String.fromEnvironment('EMAILJS_PUBLIC_KEY');

  /// Overridable so the preview build can point at a local mock server.
  static const String endpoint = String.fromEnvironment(
    'EMAILJS_ENDPOINT',
    defaultValue: 'https://api.emailjs.com/api/v1.0/email/send',
  );

  static bool get isConfigured => serviceId.isNotEmpty && templateId.isNotEmpty && publicKey.isNotEmpty;

  /// Posts [params] to the EmailJS template. Keys must match the `{{…}}`
  /// variables in the template (see docs/email_alerts_setup.md).
  Future<bool> send(Map<String, String> params) async {
    if (!isConfigured) return false;
    try {
      final res = await http
          .post(
            Uri.parse(endpoint),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'service_id': serviceId,
              'template_id': templateId,
              'user_id': publicKey,
              'template_params': params,
            }),
          )
          .timeout(const Duration(seconds: 15));
      if (res.statusCode == 200) return true;
      debugPrint('[EmailJS] ${res.statusCode}: ${res.body}');
      return false;
    } catch (e) {
      debugPrint('[EmailJS] send failed: $e');
      return false;
    }
  }
}
