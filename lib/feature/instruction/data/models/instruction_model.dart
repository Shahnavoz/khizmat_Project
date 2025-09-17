// To parse this JSON data, do
//
//     final instructionModel = instructionModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

InstructionModel instructionModelFromJson(String str) =>
    InstructionModel.fromJson(json.decode(str));

String instructionModelToJson(InstructionModel data) =>
    json.encode(data.toJson());

class InstructionModel {
  int statusCode;
  String statusMessage;
  List<Datum> data;

  InstructionModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory InstructionModel.fromJson(Map<String, dynamic> json) =>
      InstructionModel(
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
  String titleRu;
  String titleTj;
  String titleEn;
  String shortContentRu;
  String shortContentTj;
  String shortContentEn;
  DateTime updatedAt;
  int position;
  List<InstructionContentDto> instructionContentDtos;

  Datum({
    required this.id,
    required this.titleRu,
    required this.titleTj,
    required this.titleEn,
    required this.shortContentRu,
    required this.shortContentTj,
    required this.shortContentEn,
    required this.updatedAt,
    required this.position,
    required this.instructionContentDtos,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    titleRu: json["title_ru"],
    titleTj: json["title_tj"],
    titleEn: json["title_en"],
    shortContentRu: json["short_content_ru"],
    shortContentTj: json["short_content_tj"],
    shortContentEn: json["short_content_en"],
    updatedAt: DateTime.parse(json["updated_at"]),
    position: json["position"],
    instructionContentDtos: List<InstructionContentDto>.from(
      json["instruction_content_dtos"].map(
        (x) => InstructionContentDto.fromJson(x),
      ),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title_ru": titleRu,
    "title_tj": titleTj,
    "title_en": titleEn,
    "short_content_ru": shortContentRu,
    "short_content_tj": shortContentTj,
    "short_content_en": shortContentEn,
    "updated_at": updatedAt.toIso8601String(),
    "position": position,
    "instruction_content_dtos": List<dynamic>.from(
      instructionContentDtos.map((x) => x.toJson()),
    ),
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

  String getTextC(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return shortContentRu ?? shortContentEn ?? shortContentTj ?? '';
      case 'en':
        return shortContentEn ?? shortContentRu ?? shortContentTj ?? '';
      case 'tj':
      case 'fr':
        return shortContentTj ?? shortContentRu ?? shortContentEn ?? '';
      default:
        return shortContentRu ?? shortContentEn ?? shortContentTj ?? '';
    }
  }
}

class InstructionContentDto {
  int id;
  String contentRu;
  String contentTj;
  String contentEn;
  String subTitleRu;
  String subTitleTj;
  String subTitleEn;

  InstructionContentDto({
    required this.id,
    required this.contentRu,
    required this.contentTj,
    required this.contentEn,
    required this.subTitleRu,
    required this.subTitleTj,
    required this.subTitleEn,
  });

  factory InstructionContentDto.fromJson(Map<String, dynamic> json) =>
      InstructionContentDto(
        id: json["id"],
        contentRu: json["content_ru"],
        contentTj: json["content_tj"],
        contentEn: json["content_en"],
        subTitleRu: json["sub_title_ru"],
        subTitleTj: json["sub_title_tj"],
        subTitleEn: json["sub_title_en"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "content_ru": contentRu,
    "content_tj": contentTj,
    "content_en": contentEn,
    "sub_title_ru": subTitleRu,
    "sub_title_tj": subTitleTj,
    "sub_title_en": subTitleEn,
  };
  String getTextSub(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return subTitleRu ?? subTitleEn ?? subTitleTj ?? '';
      case 'en':
        return subTitleEn ?? subTitleRu ?? subTitleTj ?? '';
      case 'tj':
      case 'fr':
        return subTitleTj ?? subTitleRu ?? subTitleEn ?? '';
      default:
        return subTitleRu ?? subTitleEn ?? subTitleTj ?? '';
    }
  }

  String getTextCon(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return contentRu ?? contentEn ?? contentTj ?? '';
      case 'en':
        return contentEn ?? contentRu ?? contentTj ?? '';
      case 'tj':
      case 'fr':
        return contentTj ?? contentRu ?? contentEn ?? '';
      default:
        return contentRu ?? contentEn ?? contentTj ?? '';
    }
  }
}
