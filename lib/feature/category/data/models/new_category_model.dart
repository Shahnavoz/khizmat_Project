// To parse this JSON data, do
//
//     final newCategoryModel = newCategoryModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

NewCategoryModel newCategoryModelFromJson(String str) =>
    NewCategoryModel.fromJson(json.decode(str));
String newCategoryModelToJson(NewCategoryModel data) =>
    json.encode(data.toJson());

class NewCategoryModel {
  int statusCode;
  String statusMessage;
  Data data;

  NewCategoryModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory NewCategoryModel.fromJson(Map<String, dynamic> json) =>
      NewCategoryModel(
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
  int updatedDate;
  List<NewCategoryElement> categories;
  List<Document> documents;

  Data({
    required this.updatedDate,
    required this.categories,
    required this.documents,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    updatedDate: json["updated_date"],
    categories: List<NewCategoryElement>.from(
      json["categories"].map((x) => NewCategoryElement.fromJson(x)),
    ),
    documents: List<Document>.from(
      json["documents"].map((x) => Document.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "updated_date": updatedDate,
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
    "documents": List<dynamic>.from(documents.map((x) => x.toJson())),
  };
}

class NewCategoryElement {
  int id;
  int? position;
  Description title;
  Description description;
  String? iconId;
  dynamic gradientStartColor;
  dynamic gradientEndColor;
  bool soon;
  dynamic icon;
  int? parentId;
  bool deleted;
  int status;

  NewCategoryElement({
    required this.id,
    required this.position,
    required this.title,
    required this.description,
    required this.iconId,
    required this.gradientStartColor,
    required this.gradientEndColor,
    required this.soon,
    required this.icon,
    required this.parentId,
    required this.deleted,
    required this.status,
  });

  factory NewCategoryElement.fromJson(Map<String, dynamic> json) =>
      NewCategoryElement(
        id: json["id"],
        position: json["position"],
        title: Description.fromJson(json["title"]),
        description: Description.fromJson(json["description"]),
        iconId:
            json["icon_id"] ??
            'https://apikhizmat.ehukumat.tj/v1/file/open_source/download/889',
        gradientStartColor: json["gradient_start_color"],
        gradientEndColor: json["gradient_end_color"],
        soon: json["soon"],
        icon: json["icon"],
        parentId: json["parent_id"],
        deleted: json["deleted"],
        status: json["status"],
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
    "parent_id": parentId,
    "deleted": deleted,
    "status": status,
  };
}

class Description {
  String? tj;
  String? ru;
  String? en;

  Description({required this.tj, required this.ru, required this.en});

  factory Description.fromJson(Map<String, dynamic> json) =>
      Description(tj: json["tj"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"tj": tj, "ru": ru, "en": en};

 String getText(Locale locale) {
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

class Document {
  int id;
  int categoryId;
  DocumentCategory category;
  Description title;
  Description description;
  Type type;
  Description typeTitle;
  String? icon;
  List<ApplicantType> applicantTypes;
  bool deleted;
  int status;
  int? position;
  String? tags;

  Document({
    required this.id,
    required this.categoryId,
    required this.category,
    required this.title,
    required this.description,
    required this.type,
    required this.typeTitle,
    required this.icon,
    required this.applicantTypes,
    required this.deleted,
    required this.status,
    this.position,
    this.tags,
  });

  factory Document.fromJson(Map<String, dynamic> json) => Document(
    id: json["id"],
    categoryId: json["category_id"],
    category: DocumentCategory.fromJson(json["category"]),
    title: Description.fromJson(json["title"]),
    description: Description.fromJson(json["description"]),
    type: typeValues.map[json["type"]]!,
    typeTitle: Description.fromJson(json["type_title"]),
    icon:
        json["icon"] ??
        'https://apikhizmat.ehukumat.tj/v1/file/open_source/download/889',
    applicantTypes: List<ApplicantType>.from(
      json["applicant_types"].map((x) => applicantTypeValues.map[x]!),
    ),
    deleted: json["deleted"],
    status: json["status"],
    position: json["position"],
    tags: json["tags"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "category_id": categoryId,
    "category": category.toJson(),
    "title": title.toJson(),
    "description": description.toJson(),
    "type": typeValues.reverse[type],
    "type_title": typeTitle.toJson(),
    "icon": icon,
    "applicant_types": List<dynamic>.from(
      applicantTypes.map((x) => applicantTypeValues.reverse[x]),
    ),
    "deleted": deleted,
    "status": status,
    "position": position,
    "tags": tags,
  };
}

enum ApplicantType { INDIVIDUAL, INDIVIDUAL_ENTREPRENEUR, LEGAL_ENTITY }

final applicantTypeValues = EnumValues({
  "INDIVIDUAL": ApplicantType.INDIVIDUAL,
  "INDIVIDUAL_ENTREPRENEUR": ApplicantType.INDIVIDUAL_ENTREPRENEUR,
  "LEGAL_ENTITY": ApplicantType.LEGAL_ENTITY,
});

class DocumentCategory {
  Description title;
  String iconId;
  dynamic gradientStartColor;
  dynamic gradientEndColor;

  DocumentCategory({
    required this.title,
    required this.iconId,
    required this.gradientStartColor,
    required this.gradientEndColor,
  });

  factory DocumentCategory.fromJson(Map<String, dynamic> json) =>
      DocumentCategory(
        title: Description.fromJson(json["title"]),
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

enum Type {
  ATTORNEY,
  CERTIFICATE,
  CONCLUSION,
  LICENSE,
  NOTIFICATION,
  PERMIT,
  REFERENCE,
}

final typeValues = EnumValues({
  "ATTORNEY": Type.ATTORNEY,
  "CERTIFICATE": Type.CERTIFICATE,
  "CONCLUSION": Type.CONCLUSION,
  "LICENSE": Type.LICENSE,
  "NOTIFICATION": Type.NOTIFICATION,
  "PERMIT": Type.PERMIT,
  "REFERENCE": Type.REFERENCE,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
