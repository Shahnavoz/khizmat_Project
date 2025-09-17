import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

var storage=FlutterSecureStorage();

Future<void> getRegions() async {
  try {
    var token=await storage.read(key: 'token');
    var response = await http.post(
      Uri.parse(
        'https://apikhizmat.ehukumat.tj/v1/action?application_id=6519&lang=ru&action_key=REGIONS',
      ),
      headers: <String, String>{
        'Content-Type': 'application/json;Content-Type=utf-8',
        'Accept': 'application/json',
        'Authorization':'Bearer $token'
      },
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print(data);
    } else {
      throw Exception();
    }
  } catch (e) {
    print('ERROR:$e');
    throw Exception(e);
  }
}
