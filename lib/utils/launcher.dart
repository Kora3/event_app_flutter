import 'package:url_launcher/url_launcher.dart';

class Launcher {

  void link(String url) async {
    var uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void email(String email) async {
    await launchUrl(Uri.parse("mailto:$email"));
  }

  void tel(String tel) async {
    await launchUrl(Uri.parse("tel:$tel"));
  }
}