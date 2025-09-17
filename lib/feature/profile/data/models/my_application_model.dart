// To parse this JSON data, do
//
//     final myApplicationsModel = myApplicationsModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

MyApplicationsModel myApplicationsModelFromJson(String str) =>
    MyApplicationsModel.fromJson(json.decode(str));

String myApplicationsModelToJson(MyApplicationsModel data) =>
    json.encode(data.toJson());

class MyApplicationsModel {
  int statusCode;
  String statusMessage;
  Data data;

  MyApplicationsModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory MyApplicationsModel.fromJson(Map<String, dynamic> json) =>
      MyApplicationsModel(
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
  List<ApplicationList> applicationList;
  dynamic statistics;
  dynamic statisticsSubProcesses;
  dynamic statisticsStatuses;
  int totalItems;
  int totalPages;
  int currentPage;

  Data({
    required this.applicationList,
    required this.statistics,
    required this.statisticsSubProcesses,
    required this.statisticsStatuses,
    required this.totalItems,
    required this.totalPages,
    required this.currentPage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    applicationList: List<ApplicationList>.from(
      json["application_list"].map((x) => ApplicationList.fromJson(x)),
    ),
    statistics: json["statistics"],
    statisticsSubProcesses: json["statistics_sub_processes"],
    statisticsStatuses: json["statistics_statuses"],
    totalItems: json["totalItems"],
    totalPages: json["totalPages"],
    currentPage: json["currentPage"],
  );

  Map<String, dynamic> toJson() => {
    "application_list": List<dynamic>.from(
      applicationList.map((x) => x.toJson()),
    ),
    "statistics": statistics,
    "statistics_sub_processes": statisticsSubProcesses,
    "statistics_statuses": statisticsStatuses,
    "totalItems": totalItems,
    "totalPages": totalPages,
    "currentPage": currentPage,
  };
}

class ApplicationList {
  int id;
  dynamic subId;
  Document document;
  Category category;
  String documentType;
  Document type;
  ApplicationType applicationType;
  Status status;
  Status reviewStatus;
  Step step;
  bool reApplication;
  String cabinetType;
  String applicantName;
  String applicantTin;
  String registrationDate;
  String reviewExpiry;
  String correctionExpiry;
  String paymentExpiry;
  dynamic registrationNumber;
  String createdBy;

  ApplicationList({
    required this.id,
    required this.subId,
    required this.document,
    required this.category,
    required this.documentType,
    required this.type,
    required this.applicationType,
    required this.status,
    required this.reviewStatus,
    required this.step,
    required this.reApplication,
    required this.cabinetType,
    required this.applicantName,
    required this.applicantTin,
    required this.registrationDate,
    required this.reviewExpiry,
    required this.correctionExpiry,
    required this.paymentExpiry,
    required this.registrationNumber,
    required this.createdBy,
  });

  factory ApplicationList.fromJson(Map<String, dynamic> json) =>
      ApplicationList(
        id: json["id"],
        subId: json["sub_id"],
        document: Document.fromJson(json["document"]),
        category: Category.fromJson(json["category"]),
        documentType: json["document_type"],
        type: Document.fromJson(json["type"]),
        applicationType: ApplicationType.fromJson(json["application_type"]),
        status: Status.fromJson(json["status"]),
        reviewStatus: Status.fromJson(json["review_status"]),
        step: Step.fromJson(json["step"]),
        reApplication: json["re_application"],
        cabinetType: json["cabinet_type"],
        applicantName: json["applicant_name"],
        applicantTin: json["applicant_tin"],
        registrationDate: json["registration_date"],
        reviewExpiry: json["review_expiry"],
        correctionExpiry: json["correction_expiry"],
        paymentExpiry: json["payment_expiry"],
        registrationNumber: json["registration_number"],
        createdBy: json["created_by"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sub_id": subId,
    "document": document.toJson(),
    "category": category.toJson(),
    "document_type": documentType,
    "type": type.toJson(),
    "application_type": applicationType.toJson(),
    "status": status.toJson(),
    "review_status": reviewStatus.toJson(),
    "step": step.toJson(),
    "re_application": reApplication,
    "cabinet_type": cabinetType,
    "applicant_name": applicantName,
    "applicant_tin": applicantTin,
    "registration_date": registrationDate,
    "review_expiry": reviewExpiry,
    "correction_expiry": correctionExpiry,
    "payment_expiry": paymentExpiry,
    "registration_number": registrationNumber,
    "created_by": createdBy,
  };
}

class ApplicationType {
  String key;
  Document title;

  ApplicationType({required this.key, required this.title});

  factory ApplicationType.fromJson(Map<String, dynamic> json) =>
      ApplicationType(
        key: json["key"],
        title: Document.fromJson(json["title"]),
      );

  Map<String, dynamic> toJson() => {"key": key, "title": title.toJson()};
}

class Document {
  String tj;
  String ru;
  String en;

  Document({required this.tj, required this.ru, required this.en});

  factory Document.fromJson(Map<String, dynamic> json) =>
      Document(tj: json["tj"], ru: json["ru"], en: json["en"]);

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

class Status {
  String key;
  Document title;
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
    title: Document.fromJson(json["title"]),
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

class Step {
  Document title;
  int position;
  int count;

  Step({required this.title, required this.position, required this.count});

  factory Step.fromJson(Map<String, dynamic> json) => Step(
    title: Document.fromJson(json["title"]),
    position: json["position"],
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "title": title.toJson(),
    "position": position,
    "count": count,
  };
}
