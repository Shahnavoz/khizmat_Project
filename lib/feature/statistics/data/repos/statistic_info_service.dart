import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/feature/statistics/data/models/statistic_info_model.dart';

class StatisticInfoService {
  var storage = FlutterSecureStorage();

  Future<Data?> fetchStatisticInfo() async {
    try {
      var token = await storage.read(key: 'token');
      var response = await http.get(
        Uri.parse(
          'https://apikhizmat.ehukumat.tj/v1/application/open_source/stat',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json;Charset=utf-8',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Data categories = allDataListFromJson(response.body);
        return categories;
      } else {
        return Data(
          statuses: Statuses(all: 0, inReview: 0, denied: 0, completed: 0),
          categories: [],
          days: [],
        );
      }
    } catch (e) {
      print(e);
      Data(
        statuses: Statuses(all: 0, inReview: 0, denied: 0, completed: 0),
        categories: [],
        days: [],
      );
    }
  }
}
