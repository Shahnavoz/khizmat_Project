import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcateg_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_each_podcategory_info.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/models/licenc_info_model.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/models/subcateg_with_spec_model.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/providers/licence_provider.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/pages/licence_info.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/widgets/licence_info_container.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/pages/statistic_page.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/statistic_container.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class EachLicencePage extends ConsumerStatefulWidget {
  final Datum licenceInfo;
  final int index;
  final List<SubcategoryWithSpecs> subCategories;
  // final List<Specialization> specializations;
  // final List<Requirement> requirements;
  const EachLicencePage({
    super.key,
    required this.licenceInfo,
    required this.index,
    required this.subCategories,
    // required this.specializations,
    // required this.requirements,
  });

  @override
  ConsumerState<EachLicencePage> createState() => _EachLicencePageState();
}

class _EachLicencePageState extends ConsumerState<EachLicencePage> {
  List<Color> colors = [Colors.blue, Colors.orange, Colors.green, Colors.red];

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final licenceWithSubcategories = ref.watch(licenceSubCategsProvider);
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
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NavigationPage(),
                          ),
                        ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width25,
                      vertical: size.height20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        top_title_texts(
                          text1: S().mainText,
                          slesh1: ' / ',
                          text2: S().licenceInfo,
                          onTapT2: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LicenceInfo(),
                              ),
                            );
                          },
                          slesh2: '/ ',
                          slesh3: '',
                          text4: widget.licenceInfo.getTextN(currentLocal),
                          color: primaryColor,
                          color1: Colors.grey[600],
                        ),
                        SizedBox(height: size.height20),

                        Text(
                          widget.licenceInfo.getTextN(currentLocal),
                          style: TextStyle(
                            fontSize: size.fontSize25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: size.height18),
                        licence_info_container(
                          size: size,
                          icon: Icons.person_outline,
                          personLevel: widget.licenceInfo.getTextDP(
                            currentLocal,
                          ),
                          personName: widget.licenceInfo.getTextD(currentLocal),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: size.height15,
                          ),
                          child: licence_info_container(
                            size: size,
                            icon: Icons.location_on_outlined,
                            personLevel: S.of(context).address,
                            personName: widget.licenceInfo.getTextA(
                              currentLocal,
                            ),
                          ),
                        ),
                        licence_info_container(
                          size: size,
                          icon: Icons.category_outlined,
                          personLevel: S.of(context).serviceType,
                          personName: S().documentscountLicence(
                            widget.licenceInfo.documentsCount.toString(),
                          ),
                        ),
                        SizedBox(height: size.height35),

                        widget.licenceInfo.documentsCount == 0
                            ? SizedBox.shrink()
                            : bolshoy_zagolovok(
                              title: S.of(context).ListOfServicesOrg,
                              fontSize: size.fontSize25,
                              divider: Divider(
                                color: textDarkBlueColor,
                                thickness: 1,
                              ),
                            ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final subcat =
                                widget.subCategories[index].subcategory;
                            final spec =
                                widget.subCategories[index].specializations;

                            return GestureDetector(
                              onTap: () {
                                myShowModalBottomSheet(
                                  context,
                                  subcat,
                                  spec,
                                  [],
                                  ref,index
                                  // modalInfo,
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: size.width25,
                                    vertical: size.height45,
                                  ),
                                  child: Row(
                                    children: [
                                      Image.network(
                                        subcat.data.document.icon,
                                        width: size.imageSize100,
                                      ),
                                      SizedBox(width: size.width30),
                                      SizedBox(
                                        width: size.screenWidth * 0.70,
                                        child: Text(
                                          subcat.data.document.title.getText(
                                            currentLocal,
                                          )!,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: size.fontSize18,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder:
                              (context, index) =>
                                  SizedBox(height: size.height15),
                          itemCount: widget.subCategories.length,
                        ),

                        SizedBox(height: size.height20),

                        // bolshoy_zagolovok(title: S.of(context).statistics, color: Colors.black),

                        // ListView.separated(
                        //   shrinkWrap: true,
                        //   physics: NeverScrollableScrollPhysics(),
                        //   itemBuilder: (context, index) {
                        //     final List<int> itemCountList = [
                        //       widget.licenceInfo.totalApplicationCount!,
                        //       widget.licenceInfo.reviewApplicationsCount!,
                        //       widget.licenceInfo.confirmedApplicationsCount!,
                        //       widget.licenceInfo.rejectedApplicationsCount!,
                        //     ];

                        //     return statistic_container(
                        //       itemColor: colors,
                        //       screenWidth: size.screenWidth,
                        //       screenHeight: size.screenHeight,
                        //       index: index,
                        //       items: information,
                        //       itemCountList: itemCountList,
                        //     );
                        //   },
                        //   separatorBuilder:
                        //       (context, index) => SizedBox(height: size.height15),
                        //   itemCount: information.length,
                        // ),
                        // SizedBox(height: size.height20),

                        // Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(20),
                        //     color: Colors.white,
                        //   ),
                        //   child: Padding(
                        //     padding: const EdgeInsets.symmetric(
                        //       horizontal: 22,
                        //       vertical: 20,
                        //     ),
                        //     child: Column(
                        //       crossAxisAlignment: CrossAxisAlignment.start,

                        //       children: [
                        //         Text(
                        //           'Статистика за текущий месяц',
                        //           style: TextStyle(
                        //             fontSize: size.screenWidth * 0.045,
                        //             fontWeight: FontWeight.bold,
                        //           ),
                        //         ),
                        //         SizedBox(height: size.screenHeight * 00.020),

                        //         Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             SizedBox(),
                        //             IconButton(
                        //               onPressed: () {},
                        //               icon: Icon(
                        //                 Icons.menu,
                        //                 size: size.screenWidth * 0.042,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //         Container(
                        //           width: double.infinity,
                        //           height: 200,
                        //           decoration: BoxDecoration(border: Border.all()),
                        //         ),
                        //         SizedBox(height: size.screenHeight * 00.020),

                        //         Row(
                        //           children: [
                        //             small_color_widget(color: Colors.blue),
                        //             SizedBox(width: 15),
                        //             Text(
                        //               'Подробная статистика',
                        //               style: TextStyle(
                        //                 fontSize: size.screenWidth * 0.028,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //         SizedBox(height: size.screenHeight * 00.020),

                        //         Row(
                        //           children: [
                        //             small_color_widget(color: Colors.orange),
                        //             SizedBox(width: 15),
                        //             Text(
                        //               'В процессе рассмотрения',
                        //               style: TextStyle(
                        //                 fontSize: size.screenWidth * 0.028,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //         SizedBox(height: size.screenHeight * 0.020),

                        //         Row(
                        //           children: [
                        //             Row(
                        //               children: [
                        //                 small_color_widget(color: Colors.red),
                        //                 SizedBox(width: 15),
                        //                 Text(
                        //                   'Отклоненные заявки',
                        //                   style: TextStyle(
                        //                     fontSize: size.screenWidth * 0.028,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //             SizedBox(width: size.screenWidth * 0.055),
                        //             Row(
                        //               children: [
                        //                 small_color_widget(color: Colors.green),
                        //                 SizedBox(width: 15),
                        //                 Text(
                        //                   'Завершение заявки',
                        //                   style: TextStyle(
                        //                     fontSize: size.screenWidth * 0.028,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //           ],
                        // ),
                        // ],
                        // ),
                        // ),
                        // ),
                      ],
                    ),
                  ),
                  // SizedBox(height: size.height20),
                ],
              ),
              my_bottom_bar_widget(),
            ],
          ),
        ),
      ),
    );
  }
}




