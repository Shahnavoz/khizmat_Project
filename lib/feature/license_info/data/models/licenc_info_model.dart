// To parse this JSON data, do
//
//     final licenceInfoModel = licenceInfoModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

List<Datum> licenceListFromJson(String str) {
  final Map<String, dynamic> jsonMap = json.decode(str);
  final licenceModel = LicenceInfoModel.fromJson(jsonMap);
  return licenceModel.data;
}

String licenceInfoModelToJson(LicenceInfoModel data) =>
    json.encode(data.toJson());

class LicenceInfoModel {
  int statusCode;
  String statusMessage;
  List<Datum> data;

  LicenceInfoModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory LicenceInfoModel.fromJson(Map<String, dynamic> json) =>
      LicenceInfoModel(
        statusCode: json["status_code"],
        statusMessage: json["status_message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status_message": statusMessage,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  double? avgRate;
  int? countRates;
  String nameEn;
  String nameTj;
  String nameRu;
  String addressTj;
  String addressRu;
  String addressEn;
  String directorTj;
  String directorRu;
  String directorEn;
  String directorPositionTj;
  String directorPositionRu;
  String directorPositionEn;
  int? totalApplicationCount;
  int? reviewApplicationsCount;
  int? rejectedApplicationsCount;
  int? confirmedApplicationsCount;
  int? documentsCount;
  int? active;
  bool publish;

  Datum({
    required this.id,
    required this.avgRate,
    required this.countRates,
    required this.nameEn,
    required this.nameTj,
    required this.nameRu,
    required this.addressTj,
    required this.addressRu,
    required this.addressEn,
    required this.directorTj,
    required this.directorRu,
    required this.directorEn,
    required this.directorPositionTj,
    required this.directorPositionRu,
    required this.directorPositionEn,
    required this.totalApplicationCount,
    required this.reviewApplicationsCount,
    required this.rejectedApplicationsCount,
    required this.confirmedApplicationsCount,
    required this.documentsCount,
    required this.active,
    required this.publish,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    avgRate: json["avg_rate"] ?? 0,
    countRates: json["count_rates"] ?? 0,
    nameEn: json["name_en"],
    nameTj: json["name_tj"],
    nameRu: json["name_ru"],
    addressTj: json["address_tj"],
    addressRu: json["address_ru"],
    addressEn: json["address_en"],
    directorTj: json["director_tj"],
    directorRu: json["director_ru"],
    directorEn: json["director_en"],
    directorPositionTj: json["director_position_tj"],
    directorPositionRu: json["director_position_ru"],
    directorPositionEn: json["director_position_en"],
    totalApplicationCount: json["total_application_count"] ?? 0,
    reviewApplicationsCount: json["review_applications_count"] ?? 0,
    rejectedApplicationsCount: json["rejected_applications_count"] ?? 0,
    confirmedApplicationsCount: json["confirmed_applications_count"] ?? 0,
    documentsCount: json["documents_count"] ?? 0,
    active: json["active"],
    publish: json["publish"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "avg_rate": avgRate,
    "count_rates": countRates,
    "name_en": nameEn,
    "name_tj": nameTj,
    "name_ru": nameRu,
    "address_tj": addressTj,
    "address_ru": addressRu,
    "address_en": addressEn,
    "director_tj": directorTj,
    "director_ru": directorRu,
    "director_en": directorEn,
    "director_position_tj": directorPositionTj,
    "director_position_ru": directorPositionRu,
    "director_position_en": directorPositionEn,
    "total_application_count": totalApplicationCount,
    "review_applications_count": reviewApplicationsCount,
    "rejected_applications_count": rejectedApplicationsCount,
    "confirmed_applications_count": confirmedApplicationsCount,
    "documents_count": documentsCount,
    "active": active,
    "publish": publish,
  };
  String getTextN(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return nameRu ?? nameEn ?? nameTj ?? '';
      case 'en':
        return nameEn ?? nameRu ?? nameTj ?? '';
      case 'tj':
      case 'fr':
        return nameTj ?? nameRu ?? nameEn ?? '';
      default:
        return nameRu ?? nameEn ?? nameTj ?? '';
    }
  }

  String getTextA(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return addressRu ?? addressEn ?? addressTj ?? '';
      case 'en':
        return addressEn ?? addressRu ?? addressTj ?? '';
      case 'tj':
      case 'fr':
        return addressTj ?? addressRu ?? addressEn ?? '';
      default:
        return addressRu ?? addressEn ?? addressTj ?? '';
    }
  }

  String getTextD(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return directorRu ?? directorEn ?? directorTj ?? '';
      case 'en':
        return directorEn ?? directorRu ?? directorTj ?? '';
      case 'tj':
      case 'fr':
        return directorTj ?? directorRu ?? directorEn ?? '';
      default:
        return directorRu ?? directorEn ?? directorTj ?? '';
    }
  }

  String getTextDP(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return directorPositionRu ??
            directorPositionEn ??
            directorPositionTj ??
            '';
      case 'en':
        return directorPositionEn ??
            directorPositionRu ??
            directorPositionTj ??
            '';
      case 'tj':
      case 'fr':
        return directorPositionTj ??
            directorPositionRu ??
            directorPositionEn ??
            '';
      default:
        return directorPositionRu ??
            directorPositionEn ??
            directorPositionTj ??
            '';
    }
  }
}
