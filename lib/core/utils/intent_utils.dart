import 'package:hospedale_provider_app/core/core.dart';
import 'package:url_launcher/url_launcher.dart';

class IntentUtils {
  static Future<bool> openBrowserURL({
    required String url,
    bool inApp = false,
  }) async {
    try {
      // Ensure URL has proper scheme
      var formattedUrl = url.trim();
      if (!formattedUrl.startsWith('http://') &&
          !formattedUrl.startsWith('https://')) {
        formattedUrl = 'https://$formattedUrl';
      }

      final uri = Uri.parse(formattedUrl);
      logI("Attempting to launch URL: $formattedUrl");

      // Try to launch URL directly - don't rely on canLaunchUrl check
      // as it might return false even when URL can be launched
      try {
        final result = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        logI("Launch result: $result");
        return result;
      } catch (e) {
        logI("Failed with externalApplication, trying platformDefault: $e");
        // Fallback to platformDefault
        try {
          final result = await launchUrl(
            uri,
          );
          logI("Launch with platformDefault result: $result");
          return result;
        } catch (e2) {
          logI("Failed to launch URL: $e2");
          // Last resort: try inAppWebView
          try {
            final result = await launchUrl(
              uri,
              mode: LaunchMode.inAppWebView,
            );
            logI("Launch with inAppWebView result: $result");
            return result;
          } catch (e3) {
            logI("All launch modes failed: $e3");
            return false;
          }
        }
      }
    } catch (e) {
      logI("Error parsing or launching URL: $e");
      return false;
    }
  }

  /// Opens a payment URL in an in-app browser. The future completes when the
  /// user closes the browser (Custom Tabs on Android, SFSafariViewController on iOS).
  static Future<bool> openPaymentWebView(String url) async {
    try {
      var formattedUrl = url.trim();
      if (!formattedUrl.startsWith('http://') &&
          !formattedUrl.startsWith('https://')) {
        formattedUrl = 'https://$formattedUrl';
      }

      final uri = Uri.parse(formattedUrl);
      logI('Opening payment URL in-app: $formattedUrl');

      return await launchUrl(
        uri,
        mode: LaunchMode.inAppWebView,
      );
    } catch (e) {
      logI('Failed to open payment web view: $e');
      return false;
    }
  }

  static Future<void> makePhoneCall(String phoneNumber) async {
    /*bool hasCallSupport = false;

    canLaunchUrl(Uri(scheme: 'tel', path: '123')).then((bool result) {
        hasCallSupport = result;
    });

    logI("Has call support: $hasCallSupport");

    if (hasCallSupport) {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: phoneNumber,
      );
      await launchUrl(launchUri);
    }*/

    final launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }
}
