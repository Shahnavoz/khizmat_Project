// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:http/http.dart' as http;
// import 'package:khizmat_e_hukumat/feature/profile/data/models/full_application_info_model.dart';

// class FullApplicationInfoService {
//   var storage = FlutterSecureStorage();
//   Future<FullApplicationInfoModel> getFullInfo(int applicationId) async {
//     try {
//       var token = await storage.read(key: 'token');
//       var response = await http.get(
//         Uri.parse(
//           'https://apikhizmat.ehukumat.tj/v1/application/view?id=$applicationId',
//         ),
//         headers: <String, String>{
//           'Content-Type': 'application/json;Charset=utf-8',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//       );
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = fullApplicationInfoModelFromJson(response.body);
//         return data;
//       } else {
//         throw Exception();
//       }
//     } catch (e) {
//       throw Exception(e);
//     }
//   }
// }
