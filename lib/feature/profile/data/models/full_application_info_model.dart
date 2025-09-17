// To parse this JSON data, do
//
//     final fullApplicationInfoModel = fullApplicationInfoModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

FullApplicationInfoModel fullApplicationInfoModelFromJson(String str) =>
    FullApplicationInfoModel.fromJson(json.decode(str));

String fullApplicationInfoModelToJson(FullApplicationInfoModel data) =>
    json.encode(data.toJson());

class FullApplicationInfoModel {
  int statusCode;
  String statusMessage;
  Data data;

  FullApplicationInfoModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory FullApplicationInfoModel.fromJson(Map<String, dynamic> json) =>
      FullApplicationInfoModel(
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
  dynamic subId;
  TypeClass document;
  Category category;
  TypeClass type;
  ApplicationTypeClass applicationType;
  Status status;
  Status reviewStatus;
  bool reApplication;
  List<EachStep> steps;
  List<dynamic> invoices;
  List<dynamic> fees;
  List<ActionLog> actionLog;
  List<dynamic> oldApplications;
  List<DocumentElement> documents;
  String cabinetType;
  String applicantName;
  String applicantTin;
  dynamic pin;
  String registrationDate;
  dynamic registrationNumber;
  dynamic number;
  String terminationDate;
  String changeDate;
  String reviewExpiry;
  String correctionExpiry;
  String paymentExpiry;
  dynamic termination;
  dynamic uuid;
  dynamic registerId;
  bool usageFee;
  List<dynamic> acts;
  String createdAt;
  String deletedAt;
  String completedAt;
  String expiryDate;
  String sentDate;

  Data({
    required this.id,
    required this.subId,
    required this.document,
    required this.category,
    required this.type,
    required this.applicationType,
    required this.status,
    required this.reviewStatus,
    required this.reApplication,
    required this.steps,
    required this.invoices,
    required this.fees,
    required this.actionLog,
    required this.oldApplications,
    required this.documents,
    required this.cabinetType,
    required this.applicantName,
    required this.applicantTin,
    required this.pin,
    required this.registrationDate,
    required this.registrationNumber,
    required this.number,
    required this.terminationDate,
    required this.changeDate,
    required this.reviewExpiry,
    required this.correctionExpiry,
    required this.paymentExpiry,
    required this.termination,
    required this.uuid,
    required this.registerId,
    required this.usageFee,
    required this.acts,
    required this.createdAt,
    required this.deletedAt,
    required this.completedAt,
    required this.expiryDate,
    required this.sentDate,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    subId: json["sub_id"],
    document: TypeClass.fromJson(json["document"]),
    category: Category.fromJson(json["category"]),
    type: TypeClass.fromJson(json["type"]),
    applicationType: ApplicationTypeClass.fromJson(json["application_type"]),
    status: Status.fromJson(json["status"]),
    reviewStatus: Status.fromJson(json["review_status"]),
    reApplication: json["re_application"],
    steps: List<EachStep>.from(json["steps"].map((x) => EachStep.fromJson(x))),
    invoices: List<dynamic>.from(json["invoices"].map((x) => x)),
    fees: List<dynamic>.from(json["fees"].map((x) => x)),
    actionLog: List<ActionLog>.from(
      json["action_log"].map((x) => ActionLog.fromJson(x)),
    ),
    oldApplications: List<dynamic>.from(json["old_applications"].map((x) => x)),
    documents: List<DocumentElement>.from(
      json["documents"].map((x) => DocumentElement.fromJson(x)),
    ),
    cabinetType: json["cabinet_type"],
    applicantName: json["applicant_name"],
    applicantTin: json["applicant_tin"],
    pin: json["pin"],
    registrationDate: json["registration_date"],
    registrationNumber: json["registration_number"],
    number: json["number"],
    terminationDate: json["termination_date"],
    changeDate: json["change_date"],
    reviewExpiry: json["review_expiry"],
    correctionExpiry: json["correction_expiry"],
    paymentExpiry: json["payment_expiry"],
    termination: json["termination"],
    uuid: json["uuid"],
    registerId: json["register_id"],
    usageFee: json["usage_fee"],
    acts: List<dynamic>.from(json["acts"].map((x) => x)),
    createdAt: json["created_at"],
    deletedAt: json["deleted_at"],
    completedAt: json["completed_at"],
    expiryDate: json["expiry_date"],
    sentDate: json["sent_date"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sub_id": subId,
    "document": document.toJson(),
    "category": category.toJson(),
    "type": type.toJson(),
    "application_type": applicationType.toJson(),
    "status": status.toJson(),
    "review_status": reviewStatus.toJson(),
    "re_application": reApplication,
    "steps": List<dynamic>.from(steps.map((x) => x.toJson())),
    "invoices": List<dynamic>.from(invoices.map((x) => x)),
    "fees": List<dynamic>.from(fees.map((x) => x)),
    "action_log": List<dynamic>.from(actionLog.map((x) => x.toJson())),
    "old_applications": List<dynamic>.from(oldApplications.map((x) => x)),
    "documents": List<dynamic>.from(documents.map((x) => x.toJson())),
    "cabinet_type": cabinetType,
    "applicant_name": applicantName,
    "applicant_tin": applicantTin,
    "pin": pin,
    "registration_date": registrationDate,
    "registration_number": registrationNumber,
    "number": number,
    "termination_date": terminationDate,
    "change_date": changeDate,
    "review_expiry": reviewExpiry,
    "correction_expiry": correctionExpiry,
    "payment_expiry": paymentExpiry,
    "termination": termination,
    "uuid": uuid,
    "register_id": registerId,
    "usage_fee": usageFee,
    "acts": List<dynamic>.from(acts.map((x) => x)),
    "created_at": createdAt,
    "deleted_at": deletedAt,
    "completed_at": completedAt,
    "expiry_date": expiryDate,
    "sent_date": sentDate,
  };
}

class ActionLog {
  String date;
  Status oldReviewStatus;
  Status reviewStatus;
  String user;

  ActionLog({
    required this.date,
    required this.oldReviewStatus,
    required this.reviewStatus,
    required this.user,
  });

  factory ActionLog.fromJson(Map<String, dynamic> json) => ActionLog(
    date: json["date"],
    oldReviewStatus: Status.fromJson(json["old_review_status"]),
    reviewStatus: Status.fromJson(json["review_status"]),
    user: json["user"],
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "old_review_status": oldReviewStatus.toJson(),
    "review_status": reviewStatus.toJson(),
    "user": user,
  };
}

class Status {
  String key;
  TypeClass title;
  String backgroundColor;
  String? can;

  Status({
    required this.key,
    required this.title,
    required this.backgroundColor,
    required this.can,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    key: json["key"],
    title: TypeClass.fromJson(json["title"]),
    backgroundColor: json["background_color"],
    can: json["can"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "title": title.toJson(),
    "background_color": backgroundColor,
    "can": can,
  };
}

class TypeClass {
  String tj;
  String ru;
  String en;

  TypeClass({required this.tj, required this.ru, required this.en});

  factory TypeClass.fromJson(Map<String, dynamic> json) =>
      TypeClass(tj: json["tj"], ru: json["ru"], en: json["en"]);

  Map<String, dynamic> toJson() => {"tj": tj, "ru": ru, "en": en};

  String getText(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return ru ?? en ?? tj ?? '';
      case 'en':
        return en ?? ru ?? tj ?? '';
      case 'tj':
      case 'fr':
        return tj ?? en ?? tj ?? '';
      default:
        return ru ?? en ?? tj ?? '';
    }
  }
}

class ApplicationTypeClass {
  String? key;
  TypeClass? title;

  ApplicationTypeClass({required this.key, required this.title});

  factory ApplicationTypeClass.fromJson(Map<String, dynamic> json) =>
      ApplicationTypeClass(
        key: json["key"],
        title: json["title"] == null ? null : TypeClass.fromJson(json["title"]),
      );

  Map<String, dynamic> toJson() => {"key": key, "title": title?.toJson()};
}

class Category {
  TypeClass title;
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
    title: TypeClass.fromJson(json["title"]),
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

class DocumentElement {
  TypeClass organization;
  dynamic number;
  String date;
  String deadline;
  dynamic file;
  String status;
  List<EachStep> steps;
  ApplicationTypeClass type;

  DocumentElement({
    required this.organization,
    required this.number,
    required this.date,
    required this.deadline,
    required this.file,
    required this.status,
    required this.steps,
    required this.type,
  });

  factory DocumentElement.fromJson(Map<String, dynamic> json) =>
      DocumentElement(
        organization: TypeClass.fromJson(json["organization"]),
        number: json["number"],
        date: json["date"],
        deadline: json["deadline"],
        file: json["file"],
        status: json["status"],
        steps: List<EachStep>.from(
          json["steps"].map((x) => EachStep.fromJson(x)),
        ),
        type: ApplicationTypeClass.fromJson(json["type"]),
      );

  Map<String, dynamic> toJson() => {
    "organization": organization.toJson(),
    "number": number,
    "date": date,
    "deadline": deadline,
    "file": file,
    "status": status,
    "steps": List<dynamic>.from(steps.map((x) => x.toJson())),
    "type": type.toJson(),
  };
}

class EachStep {
  int position;
  TypeClass title;
  String type;
  List<Group> groups;

  EachStep({
    required this.position,
    required this.title,
    required this.type,
    required this.groups,
  });

  factory EachStep.fromJson(Map<String, dynamic> json) => EachStep(
    position: json["position"],
    title: TypeClass.fromJson(json["title"]),
    type: json["type"],
    groups: List<Group>.from(json["groups"].map((x) => Group.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "position": position,
    "title": title.toJson(),
    "type": type,
    "groups": List<dynamic>.from(groups.map((x) => x.toJson())),
  };
}

class Group {
  int position;
  TypeClass title;
  bool groupDuplicate;
  List<Field> fields;

  Group({
    required this.position,
    required this.title,
    required this.groupDuplicate,
    required this.fields,
  });

  factory Group.fromJson(Map<String, dynamic> json) => Group(
    position: json["position"],
    title: TypeClass.fromJson(json["title"]),
    groupDuplicate: json["group_duplicate"],
    fields: List<Field>.from(json["fields"].map((x) => Field.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "position": position,
    "title": title.toJson(),
    "group_duplicate": groupDuplicate,
    "fields": List<dynamic>.from(fields.map((x) => x.toJson())),
  };
}

class Field {
  int position;
  TypeClass title;
  TypeEnum type;
  String key;
  String? value;
  TypeClass? option;

  Field({
    required this.position,
    required this.title,
    required this.type,
    required this.key,
    this.value,
    this.option,
  });

  factory Field.fromJson(Map<String, dynamic> json) => Field(
    position: json["position"],
    title: TypeClass.fromJson(json["title"]),
    type: typeEnumValues.map[json["type"]]!,
    key: json["key"],
    value: json["value"],
    option: json["option"] == null ? null : TypeClass.fromJson(json["option"]),
  );

  Map<String, dynamic> toJson() => {
    "position": position,
    "title": title.toJson(),
    "type": typeEnumValues.reverse[type],
    "key": key,
    "value": value,
    "option": option?.toJson(),
  };
}

enum TypeEnum { DATE, DROP_DOWN, FILE, INPUT }

final typeEnumValues = EnumValues({
  "DATE": TypeEnum.DATE,
  "DROP_DOWN": TypeEnum.DROP_DOWN,
  "FILE": TypeEnum.FILE,
  "INPUT": TypeEnum.INPUT,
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
