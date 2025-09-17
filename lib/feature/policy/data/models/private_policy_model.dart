// To parse this JSON data, do
//
//     final privatePolicyModel = privatePolicyModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

PrivatePolicyModel privatePolicyModelFromJson(String str) =>
    PrivatePolicyModel.fromJson(json.decode(str));

String privatePolicyModelToJson(PrivatePolicyModel data) =>
    json.encode(data.toJson());

class PrivatePolicyModel {
  int statusCode;
  String statusMessage;
  Data data;

  PrivatePolicyModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory PrivatePolicyModel.fromJson(Map<String, dynamic> json) =>
      PrivatePolicyModel(
        statusCode: json["status_code"],
        statusMessage: json["status_message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status_message": statusMessage,
    "data": data.toJson(),
  };
}

class Data {
  int id;
  String slug;
  String titleRu;
  String titleTj;
  String titleEn;
  String descriptionRu;
  String descriptionEn;
  String descriptionTj;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic createdById;
  dynamic updatedById;
  int status;

  Data({
    required this.id,
    required this.slug,
    required this.titleRu,
    required this.titleTj,
    required this.titleEn,
    required this.descriptionRu,
    required this.descriptionEn,
    required this.descriptionTj,
    required this.createdAt,
    required this.updatedAt,
    required this.createdById,
    required this.updatedById,
    required this.status,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    slug: json["slug"],
    titleRu: json["title_ru"],
    titleTj: json["title_tj"],
    titleEn: json["title_en"],
    descriptionRu: json["description_ru"],
    descriptionEn: json["description_en"],
    descriptionTj: json["description_tj"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    createdById: json["created_by_id"],
    updatedById: json["updated_by_id"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "title_ru": titleRu,
    "title_tj": titleTj,
    "title_en": titleEn,
    "description_ru": descriptionRu,
    "description_en": descriptionEn,
    "description_tj": descriptionTj,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "created_by_id": createdById,
    "updated_by_id": updatedById,
    "status": status,
  };

  String getTextT(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return titleRu ?? titleEn ?? titleTj ?? '';
      case 'en':
        return titleEn ?? titleRu ?? titleTj ?? '';
      case 'tj':
      case 'fr':
        return titleTj ?? titleRu ?? titleEn ?? '';
      default:
        return titleRu ?? titleEn ?? titleTj ?? '';
    }
  }

  String getTextD(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return descriptionRu ?? descriptionEn ?? descriptionTj ?? '';
      case 'en':
        return descriptionEn ?? descriptionRu ?? descriptionTj ?? '';
      case 'tj':
      case 'fr':
        return descriptionTj ?? descriptionRu ?? descriptionEn ?? '';
      default:
        return descriptionRu ?? descriptionEn ?? descriptionTj ?? '';
    }
  }
}
