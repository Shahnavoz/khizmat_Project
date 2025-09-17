import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/models/licenc_info_model.dart';

class SubcategoryWithSpecs {
  final SubcategoryByDocumentIdModel subcategory;
  final List<Specialization> specializations;

  SubcategoryWithSpecs({
    required this.subcategory,
    required this.specializations,
  });
}

class LicenceWithSubcategoriesAndSpecs {
  final Datum licence;
  final List<SubcategoryWithSpecs> subcategories;

  LicenceWithSubcategoriesAndSpecs({
    required this.licence,
    required this.subcategories,
  });
}
