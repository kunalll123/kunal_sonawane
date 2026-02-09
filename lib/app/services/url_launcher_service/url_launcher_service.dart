import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService extends GetxService {
  Future<UrlLauncherService> init() async {
    return this;
  }

  /// Launch URL in external browser
  Future<bool> launchUrlString(
    String url, {
    LaunchMode mode = LaunchMode.externalApplication,
    WebViewConfiguration webViewConfiguration = const WebViewConfiguration(),
    String? webOnlyWindowName,
  }) async {
    try {
      final uri = Uri.parse(url);
      final canLaunch = await canLaunchUrl(uri);

      if (canLaunch) {
        return await launchUrl(
          uri,
          mode: mode,
          webViewConfiguration: webViewConfiguration,
          webOnlyWindowName: webOnlyWindowName,
        );
      } else {
        // Show error message
        Get.snackbar(
          'error'.tr,
          'cannot_launch_url'.tr,
          snackPosition: SnackPosition.BOTTOM,
        );
        return false;
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        'invalid_url'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
  }

  /// Launch URL in web view
  Future<bool> launchUrlInWebView(String url) async {
    return await launchUrl(Uri.parse(url), mode: LaunchMode.inAppWebView);
  }

  /// Launch URL in external browser
  Future<bool> launchUrlInBrowser(String url) async {
    return await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  }

  /// Launch phone call
  Future<bool> launchPhoneCall(String phoneNumber) async {
    final url = 'tel:$phoneNumber';
    return await launchUrl(Uri.parse(url));
  }

  /// Launch SMS
  Future<bool> launchSms(String phoneNumber, {String? message}) async {
    final url = message != null
        ? 'sms:$phoneNumber?body=${Uri.encodeComponent(message)}'
        : 'sms:$phoneNumber';
    return await launchUrl(Uri.parse(url));
  }

  /// Launch email
  Future<bool> launchEmail(
    String email, {
    String? subject,
    String? body,
  }) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        if (subject != null) 'subject': subject,
        if (body != null) 'body': body,
      },
    );
    return await launchUrl(uri);
  }

  /// Launch WhatsApp
  Future<bool> launchWhatsApp(String phoneNumber, {String? message}) async {
    final url = message != null
        ? 'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}'
        : 'https://wa.me/$phoneNumber';
    return await launchUrl(Uri.parse(url));
  }

  /// Launch Google Maps with coordinates
  Future<bool> launchGoogleMaps(
    double latitude,
    double longitude, {
    String? label,
  }) async {
    final url = label != null
        ? 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude&query_place_id=$label'
        : 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    return await launchUrl(Uri.parse(url));
  }

  /// Launch Google Maps with address
  Future<bool> launchGoogleMapsWithAddress(String address) async {
    final encodedAddress = Uri.encodeComponent(address);
    final url =
        'https://www.google.com/maps/search/?api=1&query=$encodedAddress';
    return await launchUrl(Uri.parse(url));
  }

  /// Check if URL can be launched
  Future<bool> canLaunch(String url) async {
    try {
      final uri = Uri.parse(url);
      return await canLaunchUrl(uri);
    } catch (e) {
      return false;
    }
  }

  /// Show URL launch options dialog
  void showUrlLaunchOptions(BuildContext context, String url, String title) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.open_in_browser),
            title: Text('open_in_browser'.tr),
            onTap: () {
              Navigator.of(context).pop();
              launchUrlInBrowser(url);
            },
          ),
          ListTile(
            leading: const Icon(Icons.web),
            title: Text('open_in_app'.tr),
            onTap: () {
              Navigator.of(context).pop();
              launchUrlInWebView(url);
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
