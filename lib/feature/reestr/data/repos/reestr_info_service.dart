import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/reestr/data/models/reestr_info_model.dart';

class ReestrInfoService {
  var storage = FlutterSecureStorage();

  Future<List<Certificate>> getFromReestrCertificates() async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/register/open_source?page=0&size=10',
        ),
        headers: <String, String>{
          'Content-Type': 'Application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<Certificate> certificates = reestrCertificates(
          response.body,
        );
        return certificates;
      } else {
        return List.empty();
      }
    } catch (e) {
      return [];
    }
  }
}
