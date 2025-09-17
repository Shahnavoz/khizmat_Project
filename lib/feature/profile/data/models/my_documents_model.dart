// To parse this JSON data, do
//
//     final myDocumentsModel = myDocumentsModelFromJson(jsonString);

import 'dart:convert';

MyDocumentsModel myDocumentsModelFromJson(String str) =>
    MyDocumentsModel.fromJson(json.decode(str));

String myDocumentsModelToJson(MyDocumentsModel data) =>
    json.encode(data.toJson());

class MyDocumentsModel {
  int statusCode;
  String statusMessage;
  Data data;

  MyDocumentsModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory MyDocumentsModel.fromJson(Map<String, dynamic> json) =>
      MyDocumentsModel(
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
  List<dynamic> registers;
  dynamic statistics;
  int totalItems;
  int totalPages;
  int currentPage;

  Data({
    required this.registers,
    required this.statistics,
    required this.totalItems,
    required this.totalPages,
    required this.currentPage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    registers: List<dynamic>.from(json["registers"].map((x) => x)),
    statistics: json["statistics"],
    totalItems: json["totalItems"],
    totalPages: json["totalPages"],
    currentPage: json["currentPage"],
  );

  Map<String, dynamic> toJson() => {
    "registers": List<dynamic>.from(registers.map((x) => x)),
    "statistics": statistics,
    "totalItems": totalItems,
    "totalPages": totalPages,
    "currentPage": currentPage,
  };
}
