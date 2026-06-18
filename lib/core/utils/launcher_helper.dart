/*Untuk buka browser, WhatsApp, email, telepon.

Install:

dependencies:
  url_launcher:
  
*/

import 'package:url_launcher/url_launcher.dart';

abstract final class LauncherHelper {
  LauncherHelper._();

  /// Open URL
  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  /// Call phone
  static Future<void> call(String phone) async {
    final uri = Uri.parse('tel:$phone');

    await launchUrl(uri);
  }

  /// SMS
  static Future<void> sms(String phone) async {
    final uri = Uri.parse('sms:$phone');

    await launchUrl(uri);
  }

  /// Email
  static Future<void> email({required String to, String subject = ''}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: to,
      queryParameters: {'subject': subject},
    );

    await launchUrl(uri);
  }

  /// WhatsApp
  static Future<void> openWhatsapp({
    required String phone,
    String? message,
  }) async {
    final uri = Uri.parse(
      'https://wa.me/$phone?text=${Uri.encodeComponent(message ?? '')}',
    );

    await launchUrl(uri);
  }
}
