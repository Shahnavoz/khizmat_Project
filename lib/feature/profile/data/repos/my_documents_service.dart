import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/profile/data/models/my_documents_model.dart';

class MyDocumentsService {
  var storage = FlutterSecureStorage();

  Future<MyDocumentsModel> getDocuments() async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/register/list?page=0&size=10&sort=id,desc',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = myDocumentsModelFromJson(response.body);
        return data;
      } else {
        throw Exception();
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
