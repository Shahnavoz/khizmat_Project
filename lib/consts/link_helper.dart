import 'package:url_launcher/url_launcher.dart';

class LinkHelper {
  // Универсальный метод для открытия URL или звонка
  static Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Можно показывать SnackBar или логировать ошибку
      print('Не удалось открыть $url');
    }
  }

  // Специальный метод для звонка по телефону
  static Future<void> callPhone(String phoneNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      print('Не удалось позвонить на $phoneNumber');
    }
  }

  // Специальный метод для отправки email
  static Future<void> sendEmail(String email) async {
    final Uri uri = Uri(scheme: 'mailto', path: email);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      print('Не удалось отправить письмо на $email');
    }
  }
}
