import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/categories_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/combined_category_data.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/new_category_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcateg_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/repos/category_service.dart';
import 'package:khizmat_e_hukumat/feature/statistics/data/models/statistic_info_model.dart';
import 'package:khizmat_e_hukumat/feature/statistics/data/repos/statistic_info_service.dart';

final categoriesProvider = FutureProvider<CategoriesModel>((ref) async {
  final repo = CategoryService();
  return repo.getCategories();
});

//With New Model
final categoriesWithNewModelProvider = FutureProvider<NewCategoryModel>((
  ref,
) async {
  final repo = CategoryService();
  return repo.getCategoriesWithNewModel();
});

//Getting subcategories by document_id
final categoriesDetailByDocumentIdProvider =
    FutureProvider.family<SubcategoryByDocumentIdModel, int>((
      ref,
      document_id,
    ) async {
      final repo = CategoryService();
      return repo.getCategoriesDetailInfoByDocumentId(document_id);
    });

final statisticInfoProvider = FutureProvider((ref) async {
  final repo = StatisticInfoService();
  return repo.fetchStatisticInfo();
});

// final combinedCategoriesProvider = FutureProvider<CombinedCategoryData>((
//   ref,
// ) async {
//   final repo = CategoryService();

//   // Загружаем категории
//   final newCategoryModel = await repo.getCategoriesWithNewModel();
//   final categoryIds =
//       newCategoryModel.data.categories.map((cat) => cat.id).toSet();

//   // Карты
//   final matchingMap = <int, List<SubcategoryByDocumentIdModel>>{};
//   final specMatchingMap = <int, List<Specialization>>{};

//   // Проходим по документам
//   for (var doc in newCategoryModel.data.documents) {
//     // Подкатегории
//     final detail = await repo.getCategoriesDetailInfoByDocumentId(doc.id);
//     if (categoryIds.contains(detail.data.categoryId)) {
//       matchingMap.putIfAbsent(detail.data.categoryId, () => []);
//       matchingMap[detail.data.categoryId]!.add(detail);
//     }

//     // Специализации
//     final specDetail = await repo.getSubcategsSpecializationByDocumentId(
//       doc.id,
//     );
//     final specializations = specDetail.data.specializations;
//     if (specializations.isNotEmpty) {
//       specMatchingMap[doc.id] = [
//         ...specializations..sort((a, b) => a.position.compareTo(b.position)),
//       ];
//     }
//   }

//   return CombinedCategoryData(
//     subcategoriesByCategory: matchingMap,
//     specializationsByDocId: specMatchingMap,
//   );
// });

final combinedCategoriesProvider = FutureProvider<CombinedCategoryData>((
  ref,
) async {
  final repo = CategoryService();

  // Загружаем категории
  final newCategoryModel = await repo.getCategoriesWithNewModel();
  final categoryIds =
      newCategoryModel.data.categories.map((cat) => cat.id).toSet();
  final documents = newCategoryModel.data.documents;

  // Параллельно загружаем подкатегории
  final details = await Future.wait(
    documents.map((doc) => repo.getCategoriesDetailInfoByDocumentId(doc.id)),
  );

  final matchingMap = <int, List<SubcategoryByDocumentIdModel>>{};
  final specMatchingMap = <int, List<Specialization>>{};

  // Обработка подкатегорий
  for (var detail in details) {
    final categoryId = detail.data.categoryId;
    if (categoryIds.contains(categoryId)) {
      matchingMap.putIfAbsent(categoryId, () => []);
      matchingMap[categoryId]!.add(detail);
    }
  }

  // Параллельно загружаем специализации
  final specDetails = await Future.wait(
    documents.map((doc) => repo.getSubcategsSpecializationByDocumentId(doc.id)),
  );

  // Обработка специализаций
  for (int i = 0; i < documents.length; i++) {
    final docId = documents[i].id;
    final specDetail = specDetails[i];

    final specializations = specDetail.data.specializations;
    if (specializations.isNotEmpty) {
      specMatchingMap[docId] = [
        ...specializations..sort((a, b) => a.position.compareTo(b.position)),
      ];
    }
  }

  return CombinedCategoryData(
    subcategoriesByCategory: matchingMap,
    specializationsByDocId: specMatchingMap,
  );
});

//REQUIREMENT

final requirementsProvider =
    FutureProvider.family<List<Requirement>, (int docId, int specId)>((
      ref,
      params,
    ) async {
      final repo = CategoryService();
      final docId = params.$1;
      final specId = params.$2;

      final reqModel = await repo.getSubcategsRequiremnetsByDocumentId(
        docId,
        specId,
      );
      return reqModel.data.requirements
        ..sort((a, b) => a.position!.compareTo(b.position!));
    });

// Future<void> loadAllSubcategories() async {
//   final repo = CategoryService();

//   // Берем список всех категорий и документов
//   final newCategoryModel = await repo.getCategoriesWithNewModel();
//   final documents = newCategoryModel.data.documents;

//   // Параллельно загружаем детали по всем документам
//   final details = await Future.wait(
//     documents.map((doc) => repo.getCategoriesDetailInfoByDocumentId(doc.id)),
//   );

//   final matchingMap = <int, List<SubcategoryByDocumentIdModel>>{};

//   for (var detail in details) {
//     final categoryId = detail.data.categoryId;

//     final exists = newCategoryModel.data.categories.any(
//       (cat) => cat.id == categoryId,
//     );

//     if (exists) {
//       matchingMap.putIfAbsent(categoryId, () => []);
//       matchingMap[categoryId]!.add(detail);
//     }
//   }

//   print("Найдено категорий с совпадением: ${matchingMap.length}");
// }
