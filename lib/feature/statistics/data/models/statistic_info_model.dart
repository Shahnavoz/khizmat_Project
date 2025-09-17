// To parse this JSON data, do
//
//     final statisticInfoModel = statisticInfoModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

// List<CategoryElement> categoryListFromJson(String str) {
//   final jsonMap = json.decode(str);
//   final statisticInfo = StatisticInfoModel.fromJson(jsonMap);
//   return statisticInfo.data.categories;
// }

Data allDataListFromJson(String str) {
  final jsonMap = json.decode(str);
  final statisticInfo = StatisticInfoModel.fromJson(jsonMap);
  return statisticInfo.data;
}

String statisticInfoModelToJson(StatisticInfoModel data) =>
    json.encode(data.toJson());

class StatisticInfoModel {
  int statusCode;
  String statusMessage;
  Data data;

  StatisticInfoModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory StatisticInfoModel.fromJson(Map<String, dynamic> json) =>
      StatisticInfoModel(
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
  Statuses statuses;
  List<CategoryElement> categories;
  List<Day> days;

  Data({required this.statuses, required this.categories, required this.days});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    statuses: Statuses.fromJson(json["statuses"]),
    categories: List<CategoryElement>.from(
      json["categories"].map((x) => CategoryElement.fromJson(x)),
    ),
    days: List<Day>.from(json["days"].map((x) => Day.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "statuses": statuses.toJson(),
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
    "days": List<dynamic>.from(days.map((x) => x.toJson())),
  };
}

class CategoryElement {
  int id;
  CategoryCategory category;
  int count;
  int percent;

  CategoryElement({
    required this.id,
    required this.category,
    required this.count,
    required this.percent,
  });

  factory CategoryElement.fromJson(Map<String, dynamic> json) =>
      CategoryElement(
        id: json["id"],
        category: CategoryCategory.fromJson(json["category"]),
        count: json["count"],
        percent: json["percent"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "category": category.toJson(),
    "count": count,
    "percent": percent,
  };
}

class CategoryCategory {
  Title title;
  String iconId;
  dynamic gradientStartColor;
  dynamic gradientEndColor;

  CategoryCategory({
    required this.title,
    required this.iconId,
    required this.gradientStartColor,
    required this.gradientEndColor,
  });

  factory CategoryCategory.fromJson(Map<String, dynamic> json) =>
      CategoryCategory(
        title: Title.fromJson(json["title"]),
        iconId: json["icon_id"],
        gradientStartColor: json["gradient_start_color"],
        gradientEndColor: json["gradient_end_color"],
      );

  Map<String, dynamic> toJson() => {
    "title": title.toJson(),
    "icon_id": iconId,
    "gradient_start_color": gradientStartColor,
    "gradient_end_color": gradientEndColor,
  };
}

class Title {
  String tj;
  String ru;
  String en;

  Title({required this.tj, required this.ru, required this.en});

  factory Title.fromJson(Map<String, dynamic> json) =>
      Title(tj: json["tj"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"tj": tj, "ru": ru, "en": en};

  String getTextDP(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return ru ?? en ?? tj ?? '';
      case 'en':
        return en ?? ru ?? tj ?? '';
      case 'tj':
      case 'fr':
        return tj ?? ru ?? en ?? '';
      default:
        return ru ?? en ?? tj ?? '';
    }
  }
}

class Day {
  int day;
  String date;
  Statuses statuses;

  Day({required this.day, required this.date, required this.statuses});

  factory Day.fromJson(Map<String, dynamic> json) => Day(
    day: json["day"],
    date: json["date"],
    statuses: Statuses.fromJson(json["statuses"]),
  );

  Map<String, dynamic> toJson() => {
    "day": day,
    "date": date,
    "statuses": statuses.toJson(),
  };
}

class Statuses {
  int all;
  int inReview;
  int denied;
  int completed;

  Statuses({
    required this.all,
    required this.inReview,
    required this.denied,
    required this.completed,
  });

  factory Statuses.fromJson(Map<String, dynamic> json) => Statuses(
    all: json["all"],
    inReview: json["in_review"],
    denied: json["denied"],
    completed: json["completed"],
  );

  Map<String, dynamic> toJson() => {
    "all": all,
    "in_review": inReview,
    "denied": denied,
    "completed": completed,
  };
}
