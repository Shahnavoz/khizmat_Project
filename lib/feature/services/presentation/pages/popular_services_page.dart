import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/page_for_each_category.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class PopularServicesPage extends ConsumerStatefulWidget {
  const PopularServicesPage({super.key});

  @override
  ConsumerState<PopularServicesPage> createState() =>
      _PopularServicesPageState();
}

class _PopularServicesPageState extends ConsumerState<PopularServicesPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    // final asyncData = ref.watch(categoriesProvider);
    final asyncDataWithNewModel = ref.watch(categoriesWithNewModelProvider);
    final size = AdaptiveSize(context);
    final currentLocal = ref.watch(localeProvider);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            my_appbar_widget_main(
              media: media,
              onTap:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NavigationPage()),
                  ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: asyncDataWithNewModel.when(
                data: (model) {
                  final categories = model.data.categories;

                  return Column(
                    children: [
                      top_title_texts(
                        text1: S().mainText,
                        color: primaryColor,
                        text4: S().categorii,
                        color1: Colors.grey[600],
                        slesh1: ' /',
                        slesh2: '',
                        slesh3: '',
                      ),
                      SizedBox(height: size.height15),

                      bolshoy_zagolovok(title: S.of(context).popularServices),

                      ListView.separated(
                        shrinkWrap: true,
                        itemCount: categories.length,
                        physics: ClampingScrollPhysics(),
                        separatorBuilder:
                            (context, index) => const SizedBox(height: 30),
                        itemBuilder: (context, index) {
                          //document_id
                          final document_id = model.data.documents[index].id;
                          print('My DoCUMENT ID: $document_id');
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => PageForEachCategory(
                                        category: categories[index],
                                        document_id: document_id,
                                      ),
                                ),
                              );
                            },
                            child: Container(
                              height: media.height * 0.25,
                              padding: const EdgeInsets.only(top: 35),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey[200]!,
                                    spreadRadius: 2,
                                    offset: Offset(1, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Positioned(
                                    top: 50,
                                    left: media.width * 0.3,
                                    child: Container(
                                      width: media.width * 0.15,
                                      height: media.height * 0.08,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFeaebec),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.network(
                                        categories[index].iconId!,
                                        width: media.width * 0.15,
                                      ),
                                      const SizedBox(height: 30),
                                      Center(
                                        child: SizedBox(
                                          width: media.width * 0.8,
                                          child: Text(
                                            categories[index].title.getText(
                                              currentLocal!,
                                            ),
                                            textAlign: TextAlign.center,
                                            style:  TextStyle(
                                              fontSize: size.fontSize20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
                error: (error, stack) => Center(child: Text('Ошибка: $error')),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),
            my_bottom_bar_widget(),
          ],
        ),
      ),
    );
  }
}
