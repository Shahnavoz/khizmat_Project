import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/license_info/data/models/licenc_info_model.dart';

class LicenceService {
  var storage = FlutterSecureStorage();

  Future<List<Datum>> getLicenceInfo() async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/admin/handbook/organizations-by-rating',
        ),

        headers: <String, String>{
          'Content-Type': 'Application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return licenceListFromJson(response.body);
      } else {
        return List.empty();
      }
    } catch (e) {
      print(e);
      return [];
    }
  }
}
