import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/news/data/models/news_model.dart';

final newsContentProvider = FutureProvider<Data?>((ref) async {
  final repo = NewsService();
  return repo.getNewsContent();
});

class NewsService {
  var storage = FlutterSecureStorage();

  Future<Data?> getNewsContent({int page = 0, int size = 2}) async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/admin/open_source/news?page=$page&size=$size',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body);
        return contentListFromJson(response.body);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
