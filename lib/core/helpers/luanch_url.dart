import 'package:url_launcher/url_launcher.dart';

class LaunchHelper {
  static Future<void> callPhoneNumber(String phone) async {
    await launchUrl(Uri(scheme: 'tel', path: phone));
  }

  static Future<void> openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  // Opens the maps app, or the browser when there is none
  static Future<void> openMap(double latitude, double longitude) async {
    await launchUrl(
      Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '$latitude,$longitude',
      }),
      mode: LaunchMode.externalApplication,
    );
  }
}
