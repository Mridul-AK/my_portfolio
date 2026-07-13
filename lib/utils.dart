import 'package:url_launcher/url_launcher.dart';

/// Opens a URL (mailto:, https:, tel:) in the appropriate external app.
Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
