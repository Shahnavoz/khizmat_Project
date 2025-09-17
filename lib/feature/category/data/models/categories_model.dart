// To parse this JSON data, do
//
//     final categoriesModel = categoriesModelFromJson(jsonString);

import 'dart:convert';

// CategoriesModel categoriesModelFromJson(String str) =>
//     CategoriesModel.fromJson(json.decode(str));

String categoriesModelToJson(CategoriesModel data) =>
    json.encode(data.toJson());

class CategoriesModel {
  int statusCode;
  String statusMessage;
  Data data;

  CategoriesModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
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
  List<Category> categories;

  Data({required this.categories});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    categories: List<Category>.from(
      json["categories"].map((x) => Category.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
  };
}

class Category {
  int id;
  int? position;
  Description title;
  Description description;
  String iconId;
  dynamic gradientStartColor;
  dynamic gradientEndColor;
  bool soon;
  dynamic icon;
  List<Category>? subCategories;

  Category({
    required this.id,
    required this.position,
    required this.title,
    required this.description,
    required this.iconId,
    required this.gradientStartColor,
    required this.gradientEndColor,
    required this.soon,
    required this.icon,
    required this.subCategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    position: json["position"],
    title: Description.fromJson(json["title"]),
    description: Description.fromJson(json["description"]),
    iconId: json["icon_id"],
    gradientStartColor: json["gradient_start_color"],
    gradientEndColor: json["gradient_end_color"],
    soon: json["soon"],
    icon: json["icon"],
    subCategories:
        json["sub_categories"] == null
            ? []
            : List<Category>.from(
              json["sub_categories"]!.map((x) => Category.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "position": position,
    "title": title.toJson(),
    "description": description.toJson(),
    "icon_id": iconId,
    "gradient_start_color": gradientStartColor,
    "gradient_end_color": gradientEndColor,
    "soon": soon,
    "icon": icon,
    "sub_categories":
        subCategories == null
            ? []
            : List<dynamic>.from(subCategories!.map((x) => x.toJson())),
  };
}

class Description {
  String tj;
  String ru;
  String en;

  Description({required this.tj, required this.ru, required this.en});

  factory Description.fromJson(Map<String, dynamic> json) =>
      Description(tj: json["tj"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"tj": tj, "ru": ru, "en": en};
}
