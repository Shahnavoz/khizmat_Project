// To parse this JSON data, do
//
//     final reestrInfoModel = reestrInfoModelFromJson(jsonString);

import 'dart:convert';

ReestrInfoModel reestrInfoModelFromJson(String str) =>
    ReestrInfoModel.fromJson(json.decode(str));

List<Certificate> reestrCertificates(String str) {
  final jsonMap = json.decode(str);
  final reestrInfo = ReestrInfoModel.fromJson(jsonMap);
  return reestrInfo.data.certificates;
}

String reestrInfoModelToJson(ReestrInfoModel data) =>
    json.encode(data.toJson());

class ReestrInfoModel {
  int statusCode;
  String statusMessage;
  Data data;

  ReestrInfoModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory ReestrInfoModel.fromJson(Map<String, dynamic> json) =>
      ReestrInfoModel(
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
  List<Certificate> certificates;
  int totalItems;
  int totalPages;
  int currentPage;

  Data({
    required this.certificates,
    required this.totalItems,
    required this.totalPages,
    required this.currentPage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    certificates: List<Certificate>.from(
      json["certificates"].map((x) => Certificate.fromJson(x)),
    ),
    totalItems: json["totalItems"],
    totalPages: json["totalPages"],
    currentPage: json["currentPage"],
  );

  Map<String, dynamic> toJson() => {
    "certificates": List<dynamic>.from(certificates.map((x) => x.toJson())),
    "totalItems": totalItems,
    "totalPages": totalPages,
    "currentPage": currentPage,
  };
}

class Certificate {
  bool active;
  StatusClass status;
  int tin;
  String? pin;
  Name name;
  Document? region;
  Document? subRegion;
  Address address;
  String registerNumber;
  dynamic serial;
  String number;
  RegistrationDate registrationDate;
  String expiryDate;
  CertificateType type;
  Document typeTitle;
  Document document;
  Category category;
  List<dynamic> specializations;
  String specializationIds;
  List<dynamic> activityAddresses;
  dynamic history;
  bool importRegister;
  Document organization;
  Document organizationDirector;
  bool isMultiSpecialization;
  List<Addition> additions;
  String uuid;

  Certificate({
    required this.active,
    required this.status,
    required this.tin,
    required this.pin,
    required this.name,
    required this.region,
    required this.subRegion,
    required this.address,
    required this.registerNumber,
    required this.serial,
    required this.number,
    required this.registrationDate,
    required this.expiryDate,
    required this.type,
    required this.typeTitle,
    required this.document,
    required this.category,
    required this.specializations,
    required this.specializationIds,
    required this.activityAddresses,
    required this.history,
    required this.importRegister,
    required this.organization,
    required this.organizationDirector,
    required this.isMultiSpecialization,
    required this.additions,
    required this.uuid,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) => Certificate(
    active: json["active"],
    status: StatusClass.fromJson(json["status"]),
    tin: json["tin"],
    pin: json["pin"],
    name: nameValues.map[json["name"]]!,
    region: json["region"] == null ? null : Document.fromJson(json["region"]),
    subRegion:
        json["subRegion"] == null ? null : Document.fromJson(json["subRegion"]),
    address: addressValues.map[json["address"]]!,
    registerNumber: json["register_number"],
    serial: json["serial"],
    number: json["number"],
    registrationDate: registrationDateValues.map[json["registration_date"]]!,
    expiryDate: json["expiry_date"],
    type: certificateTypeValues.map[json["type"]]!,
    typeTitle: Document.fromJson(json["type_title"]),
    document: Document.fromJson(json["document"]),
    category: Category.fromJson(json["category"]),
    specializations: List<dynamic>.from(json["specializations"].map((x) => x)),
    specializationIds: json["specialization_ids"],
    activityAddresses: List<dynamic>.from(
      json["activity_addresses"].map((x) => x),
    ),
    history: json["history"],
    importRegister: json["import_register"],
    organization: Document.fromJson(json["organization"]),
    organizationDirector: Document.fromJson(json["organization_director"]),
    isMultiSpecialization: json["is_multi_specialization"],
    additions: List<Addition>.from(
      json["additions"].map((x) => Addition.fromJson(x)),
    ),
    uuid: json["uuid"],
  );

  Map<String, dynamic> toJson() => {
    "active": active,
    "status": status.toJson(),
    "tin": tin,
    "pin": pin,
    "name": nameValues.reverse[name],
    "region": region?.toJson(),
    "subRegion": subRegion?.toJson(),
    "address": addressValues.reverse[address],
    "register_number": registerNumber,
    "serial": serial,
    "number": number,
    "registration_date": registrationDateValues.reverse[registrationDate],
    "expiry_date": expiryDate,
    "type": certificateTypeValues.reverse[type],
    "type_title": typeTitle.toJson(),
    "document": document.toJson(),
    "category": category.toJson(),
    "specializations": List<dynamic>.from(specializations.map((x) => x)),
    "specialization_ids": specializationIds,
    "activity_addresses": List<dynamic>.from(activityAddresses.map((x) => x)),
    "history": history,
    "import_register": importRegister,
    "organization": organization.toJson(),
    "organization_director": organizationDirector.toJson(),
    "is_multi_specialization": isMultiSpecialization,
    "additions": List<dynamic>.from(additions.map((x) => x.toJson())),
    "uuid": uuid,
  };
}

class Addition {
  String key;
  TitleKey titleKey;
  int position;
  Document? title;
  String? value;
  List<DuplicableValue>? duplicableValues;
  AdditionType type;

  Addition({
    required this.key,
    required this.titleKey,
    required this.position,
    required this.title,
    required this.value,
    required this.duplicableValues,
    required this.type,
  });

  factory Addition.fromJson(Map<String, dynamic> json) => Addition(
    key: json["key"],
    titleKey: titleKeyValues.map[json["title_key"]]!,
    position: json["position"],
    title: json["title"] == null ? null : Document.fromJson(json["title"]),
    value: json["value"],
    duplicableValues:
        json["duplicable_values"] == null
            ? []
            : List<DuplicableValue>.from(
              json["duplicable_values"]!.map(
                (x) => DuplicableValue.fromJson(x),
              ),
            ),
    type: additionTypeValues.map[json["type"]]!,
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "title_key": titleKeyValues.reverse[titleKey],
    "position": position,
    "title": title?.toJson(),
    "value": value,
    "duplicable_values":
        duplicableValues == null
            ? []
            : List<dynamic>.from(duplicableValues!.map((x) => x.toJson())),
    "type": additionTypeValues.reverse[type],
  };
}

class DuplicableValue {
  int row;
  int position;
  String? value;
  Document? option;

  DuplicableValue({
    required this.row,
    required this.position,
    required this.value,
    required this.option,
  });

  factory DuplicableValue.fromJson(Map<String, dynamic> json) =>
      DuplicableValue(
        row: json["row"],
        position: json["position"],
        value: json["value"],
        option:
            json["option"] == null ? null : Document.fromJson(json["option"]),
      );

  Map<String, dynamic> toJson() => {
    "row": row,
    "position": position,
    "value": value,
    "option": option?.toJson(),
  };
}

class Document {
  String tj;
  String ru;
  String en;

  Document({required this.tj, required this.ru, required this.en});

  factory Document.fromJson(Map<String, dynamic> json) =>
      Document(tj: json["tj"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"tj": tj, "ru": ru, "en": en};
}

enum TitleKey { BABY_DATA, EMPTY, FITO_RECIPIENT_COUNTRY }

final titleKeyValues = EnumValues({
  "BABY_DATA": TitleKey.BABY_DATA,
  "": TitleKey.EMPTY,
  "FITO_RECIPIENT_COUNTRY": TitleKey.FITO_RECIPIENT_COUNTRY,
});

enum AdditionType { TEXT, TEXT_GROUP }

final additionTypeValues = EnumValues({
  "TEXT": AdditionType.TEXT,
  "TEXT_GROUP": AdditionType.TEXT_GROUP,
});

enum Address { ADDRESS, EMPTY }

final addressValues = EnumValues({
  "Сино": Address.ADDRESS,
  "в.Сугд, ш.Хучанд": Address.EMPTY,
});

class Category {
  Document title;
  String iconId;
  dynamic gradientStartColor;
  dynamic gradientEndColor;

  Category({
    required this.title,
    required this.iconId,
    required this.gradientStartColor,
    required this.gradientEndColor,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    title: Document.fromJson(json["title"]),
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

enum Name { EMPTY, NAME }

final nameValues = EnumValues({
  "Тестов Тест": Name.EMPTY,
  "Кенджаева Фарзуна": Name.NAME,
});

enum RegistrationDate { THE_06082025, THE_07082025 }

final registrationDateValues = EnumValues({
  "06.08.2025": RegistrationDate.THE_06082025,
  "07.08.2025": RegistrationDate.THE_07082025,
});

class StatusClass {
  StatusEnum status;
  Background background;
  Document title;

  StatusClass({
    required this.status,
    required this.background,
    required this.title,
  });

  factory StatusClass.fromJson(Map<String, dynamic> json) => StatusClass(
    status: statusEnumValues.map[json["status"]]!,
    background: backgroundValues.map[json["background"]]!,
    title: Document.fromJson(json["title"]),
  );

  Map<String, dynamic> toJson() => {
    "status": statusEnumValues.reverse[status],
    "background": backgroundValues.reverse[background],
    "title": title.toJson(),
  };
}

enum Background { THE_3_ED857 }

final backgroundValues = EnumValues({"#3ED857": Background.THE_3_ED857});

enum StatusEnum { ACTIVE }

final statusEnumValues = EnumValues({"ACTIVE": StatusEnum.ACTIVE});

enum CertificateType { ATTORNEY, PERMIT }

final certificateTypeValues = EnumValues({
  "ATTORNEY": CertificateType.ATTORNEY,
  "PERMIT": CertificateType.PERMIT,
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
