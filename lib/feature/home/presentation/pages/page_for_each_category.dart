import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/new_category_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/category/presentation/pages/my_category_page.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_each_podcategory_info.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class PageForEachCategory extends ConsumerStatefulWidget {
  final NewCategoryElement category;
  final int document_id;
  const PageForEachCategory({
    super.key,
    required this.category,
    required this.document_id,
  });

  @override
  ConsumerState<PageForEachCategory> createState() =>
      _PageForEachCategoryState();
}

class _PageForEachCategoryState extends ConsumerState<PageForEachCategory> {
  @override
  Widget build(BuildContext context) {
    final asyncCombined = ref.watch(combinedCategoriesProvider);
    final size = AdaptiveSize(context);
    final media = MediaQuery.of(context).size;
    final currentLocal = ref.watch(localeProvider);
    return Scaffold(
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: media.height),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  my_appbar_widget_main(
                    media: media,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NavigationPage(),
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: size.height20,
                      left: size.width20,
                      right: size.width20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        top_title_texts(
                          text1: S.of(context).mainText,
                          color: primaryColor,
                          color1: Color(0xFF787878),
                          text2: S.of(context).categorii,
                          onTapT2: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyCategoryPage(),
                              ),
                            );
                          },
                          text4: widget.category.title.getText(currentLocal),
                          slesh1: '/',
                          slesh2: '/',
                          slesh3: '',
                        ),
                        SizedBox(height: size.height35),
                        bolshoy_zagolovok(
                          title: widget.category.title.getText(currentLocal),
                          fontSize: size.fontSize22,
                        ),
                        SizedBox(height: size.height20),

                        asyncCombined.when(
                          data: (combined) {
                            // Фильтруем только нужный categoryId
                            // final subcategories = map[widget.category.id] ?? [];
                            final subcategories =
                                combined.subcategoriesByCategory[widget
                                    .category
                                    .id] ??
                                [];

                            return ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: subcategories.length,
                              separatorBuilder:
                                  (context, index) =>
                                      SizedBox(height: size.height15),
                              itemBuilder: (context, index) {
                                final sub = subcategories[index];
                                final doc = sub.data.document;

                                // достаем specialization
                                final spec =
                                    combined.specializationsByDocId[doc.id] ??
                                    [];

                                return GestureDetector(
                                  onTap: () {
                                    if (spec.isEmpty) {
                                      // specialization нет → открываем без требований
                                      myShowModalBottomSheet(
                                        context,
                                        sub,
                                        [],
                                        [],
                                        ref,
                                        index,
                                        // modalInfo, // requirements пустые
                                      );
                                    } else {
                                      // specialization есть → грузим requirements
                                      final selectedSpec = spec.first;
                                      final asyncReq = ref.read(
                                        requirementsProvider((
                                          doc.id,
                                          selectedSpec.id!,
                                        )).future,
                                      );

                                      asyncReq
                                          .then((requirements) {
                                            myShowModalBottomSheet(
                                              context,
                                              sub,
                                              spec,
                                              requirements,
                                              ref,
                                              index,
                                            );
                                          })
                                          .catchError((e) {
                                            // обработка ошибки
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Ошибка загрузки: $e",
                                                ),
                                              ),
                                            );
                                          });
                                    }
                                  },
                                  child: Card(
                                    color: Colors.white,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: size.width20,
                                        vertical: size.height25,
                                      ),
                                      child: ListTile(
                                        leading: Image.network(
                                          sub.data.document.icon,
                                          errorBuilder:
                                              (_, __, ___) => const Icon(
                                                Icons.broken_image,
                                              ),
                                        ),
                                        title: Text(
                                          sub.data.document.title.getText(
                                            currentLocal,
                                          ),
                                          style: TextStyle(
                                            fontSize: size.fontSize16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          error:
                              (error, stackTrace) =>
                                  Center(child: Text('Error: $error')),
                          loading:
                              () => Center(
                                child: CircularProgressIndicator(
                                  color: primaryColor,
                                  padding: EdgeInsets.symmetric(vertical: 15),
                                ),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height20),

              my_bottom_bar_widget(),
            ],
          ),
        ),
      ),
    );
  }
}
