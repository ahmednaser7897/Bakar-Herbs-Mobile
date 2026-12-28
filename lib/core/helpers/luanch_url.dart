import 'package:url_launcher/url_launcher.dart';

class LaunchHelper {
  static Future<void> callPhoneNumber(String phone) async {
    await launchUrl(Uri(scheme: 'tel', path: phone));
  }
}
