// import 'dart:convert';

// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:http/http.dart' as http;

// class CategoryService {
//   var storage = FlutterSecureStorage();

//   Future<void> getCategories() async {
//     try {
//       var token = await storage.read(key: 'token');
//       var response = await http.get(
//         Uri.parse(
//           'https://apikhizmat.ehukumat.tj/v1/reference/documents/categories',
//         ),

//         headers: <String, String>{
//           'Content-Type': 'Application/json;Charset=utf-8',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         var data = jsonDecode(response.body);
//         print(data['data']!['categories']);
//       }
//     } catch (e) {
//       print(e);
//     }
//   }
// }
