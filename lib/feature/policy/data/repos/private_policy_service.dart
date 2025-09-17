import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/policy/data/models/private_policy_model.dart';

class PrivatePolicyService {
  var storage = FlutterSecureStorage();

  Future<PrivatePolicyModel?> getPolicyDocument() async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/admin/open_source/alert/privatepolicy',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final policyInfo = privatePolicyModelFromJson(response.body);
        return policyInfo;
      }
      else{
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
