import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/repos/category_service.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/models/licenc_info_model.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/models/subcateg_with_spec_model.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/repos/licence_service.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';

final licenceProvider = FutureProvider<List<Datum>>((ref) async {
  final repo = LicenceService();
  return repo.getLicenceInfo();
});

class LicenceWithSubcategories {
  final Datum licence;
  final List<SubcategoryByDocumentIdModel> subcategories;

  LicenceWithSubcategories({
    required this.licence,
    required this.subcategories,
  });
}

// final licenceSubCategsProvider = FutureProvider<List<LicenceWithSubcategories>>(
//   (ref) async {
//     final categoryRepo = CategoryService();
//     final licenceRepo = LicenceService();

//     // Загружаем лицензии
//     final licences = await licenceRepo.getLicenceInfo();

//     // Загружаем все категории
//     final newCategoryModel = await categoryRepo.getCategoriesWithNewModel();

//     // Загружаем все детали категорий
//     final detailsFutures = newCategoryModel.data.documents.map(
//       (doc) => categoryRepo.getCategoriesDetailInfoByDocumentId(doc.id),
//     );

//     final allDetails = await Future.wait(detailsFutures);

//     // Для каждой лицензии собираем только её подкатегории
//     final result =
//         licences.map((licence) {
//           final matchingSubcategories =
//               allDetails.where((detail) {
//                 return detail.data.organization.ru == licence.nameRu;
//               }).toList();

//           return LicenceWithSubcategories(
//             licence: licence,
//             subcategories: matchingSubcategories,
//           );
//         }).toList();

//     return result;
//   },
// );

final licenceSubCategsProvider =
    FutureProvider<List<LicenceWithSubcategoriesAndSpecs>>((ref) async {
      final categoryRepo = CategoryService();
      final licenceRepo = LicenceService();
      final currentLocale = ref.watch(localeProvider);

      // Загружаем лицензии
      final licences = await licenceRepo.getLicenceInfo();

      // Загружаем все категории
      final newCategoryModel = await categoryRepo.getCategoriesWithNewModel();

      // Загружаем все детали категорий
      final detailsFutures = newCategoryModel.data.documents.map(
        (doc) => categoryRepo.getCategoriesDetailInfoByDocumentId(doc.id),
      );
      final allDetails = await Future.wait(detailsFutures);

      // Загружаем все специализации для документов
      final specFutures = newCategoryModel.data.documents.map(
        (doc) => categoryRepo.getSubcategsSpecializationByDocumentId(doc.id),
      );
      final allSpecs = await Future.wait(specFutures);

      // Мапа: documentId → список специализаций
      final specMap = <int, List<Specialization>>{};
      for (var specDetail in allSpecs) {
        for (var each in specDetail.data.specializations) {
          specMap[each.id!] = [
            ...specDetail.data.specializations
              ..sort((a, b) => a.position.compareTo(b.position)),
          ];
        }
      }

      // Собираем результат
      final result =
          licences.map((licence) {
            final matchingSubcategories =
                allDetails
                    .where((detail) {
                      return detail.data.organization.getText(currentLocale) ==
                          licence.getTextN(currentLocale);
                    })
                    .map((detail) {
                      final specs = specMap[detail.data.document.id] ?? [];
                      return SubcategoryWithSpecs(
                        subcategory: detail,
                        specializations: specs,
                      );
                    })
                    .toList();

            return LicenceWithSubcategoriesAndSpecs(
              licence: licence,
              subcategories: matchingSubcategories,
            );
          }).toList();

      return result;
    });
