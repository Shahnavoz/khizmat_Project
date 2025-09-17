import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';

class CombinedCategoryData {
  final Map<int, List<SubcategoryByDocumentIdModel>> subcategoriesByCategory;
  final Map<int, List<Specialization>> specializationsByDocId;

  CombinedCategoryData({
    required this.subcategoriesByCategory,
    required this.specializationsByDocId,
  });
}
