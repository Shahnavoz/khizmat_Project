// To parse this JSON data, do
//
//     final newsModel = newsModelFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

NewsModel newsModelFromJson(String str) => NewsModel.fromJson(json.decode(str));
Data contentListFromJson(String str) {
  final Map<String, dynamic> jsonMap = json.decode(str);
  final newsModel = NewsModel.fromJson(jsonMap);
  return newsModel.data;
}

String newsModelToJson(NewsModel data) => json.encode(data.toJson());

class NewsModel {
  int statusCode;
  String statusMessage;
  Data data;

  NewsModel({
    required this.statusCode,
    required this.statusMessage,
    required this.data,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) => NewsModel(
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
  List<Content> content;
  Pageable pageable;
  int totalPages;
  int totalElements;
  bool last;
  int size;
  int number;
  Sort sort;
  int numberOfElements;
  bool first;
  bool empty;

  Data({
    required this.content,
    required this.pageable,
    required this.totalPages,
    required this.totalElements,
    required this.last,
    required this.size,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.first,
    required this.empty,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    content: List<Content>.from(
      json["content"].map((x) => Content.fromJson(x)),
    ),
    pageable: Pageable.fromJson(json["pageable"]),
    totalPages: json["totalPages"],
    totalElements: json["totalElements"],
    last: json["last"],
    size: json["size"],
    number: json["number"],
    sort: Sort.fromJson(json["sort"]),
    numberOfElements: json["numberOfElements"],
    first: json["first"],
    empty: json["empty"],
  );

  Map<String, dynamic> toJson() => {
    "content": List<dynamic>.from(content.map((x) => x.toJson())),
    "pageable": pageable.toJson(),
    "totalPages": totalPages,
    "totalElements": totalElements,
    "last": last,
    "size": size,
    "number": number,
    "sort": sort.toJson(),
    "numberOfElements": numberOfElements,
    "first": first,
    "empty": empty,
  };
}

class Content {
  int id;
  String titleRu;
  String titleTj;
  String titleEn;
  String shortDescriptionRu;
  String shortDescriptionEn;
  String shortDescriptionTj;
  String type;
  DateTime updatedAt;
  List<ContentFile> contentFiles;

  Content({
    required this.id,
    required this.titleRu,
    required this.titleTj,
    required this.titleEn,
    required this.shortDescriptionRu,
    required this.shortDescriptionEn,
    required this.shortDescriptionTj,
    required this.type,
    required this.updatedAt,
    required this.contentFiles,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
    id: json["id"],
    titleRu: json["title_ru"],
    titleTj: json["title_tj"],
    titleEn: json["title_en"],
    shortDescriptionRu: json["short_description_ru"],
    shortDescriptionEn: json["short_description_en"],
    shortDescriptionTj: json["short_description_tj"],
    type: json["type"],
    updatedAt: DateTime.parse(json["updated_at"]),
    contentFiles: List<ContentFile>.from(
      json["content_files"].map((x) => ContentFile.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title_ru": titleRu,
    "title_tj": titleTj,
    "title_en": titleEn,
    "short_description_ru": shortDescriptionRu,
    "short_description_en": shortDescriptionEn,
    "short_description_tj": shortDescriptionTj,
    "type": type,
    "updated_at": updatedAt.toIso8601String(),
    "content_files": List<dynamic>.from(contentFiles.map((x) => x.toJson())),
  };

  String getText(Locale locale) {
    switch (locale.languageCode) {
      case 'ru':
        return shortDescriptionRu ??
            shortDescriptionEn ??
            shortDescriptionTj ??
            '';
      case 'en':
        return shortDescriptionEn ??
            shortDescriptionRu ??
            shortDescriptionTj ??
            '';
      case 'tj':
      case 'fr':
        return shortDescriptionTj ??
            shortDescriptionRu ??
            shortDescriptionEn ??
            '';
      default:
        return shortDescriptionRu ??
            shortDescriptionEn ??
            shortDescriptionTj ??
            '';
    }
  }

  String getTextD(Locale locale) {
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
}

class ContentFile {
  int fileId;
  String name;
  String extension;
  int size;
  String downloadUri;

  ContentFile({
    required this.fileId,
    required this.name,
    required this.extension,
    required this.size,
    required this.downloadUri,
  });

  factory ContentFile.fromJson(Map<String, dynamic> json) => ContentFile(
    fileId: json["fileId"],
    name: json["name"],
    extension: json["extension"],
    size: json["size"],
    downloadUri: json["download_uri"],
  );

  Map<String, dynamic> toJson() => {
    "fileId": fileId,
    "name": name,
    "extension": extension,
    "size": size,
    "download_uri": downloadUri,
  };
}

class Pageable {
  Sort sort;
  int offset;
  int pageNumber;
  int pageSize;
  bool paged;
  bool unpaged;

  Pageable({
    required this.sort,
    required this.offset,
    required this.pageNumber,
    required this.pageSize,
    required this.paged,
    required this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) => Pageable(
    sort: Sort.fromJson(json["sort"]),
    offset: json["offset"],
    pageNumber: json["pageNumber"],
    pageSize: json["pageSize"],
    paged: json["paged"],
    unpaged: json["unpaged"],
  );

  Map<String, dynamic> toJson() => {
    "sort": sort.toJson(),
    "offset": offset,
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "paged": paged,
    "unpaged": unpaged,
  };
}

class Sort {
  bool sorted;
  bool unsorted;
  bool empty;

  Sort({required this.sorted, required this.unsorted, required this.empty});

  factory Sort.fromJson(Map<String, dynamic> json) => Sort(
    sorted: json["sorted"],
    unsorted: json["unsorted"],
    empty: json["empty"],
  );

  Map<String, dynamic> toJson() => {
    "sorted": sorted,
    "unsorted": unsorted,
    "empty": empty,
  };
}
