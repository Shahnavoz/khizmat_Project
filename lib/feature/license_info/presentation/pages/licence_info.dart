import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/license_info/data/providers/licence_provider.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/pages/each_licence_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class LicenceInfo extends ConsumerStatefulWidget {
  const LicenceInfo({super.key});

  @override
  ConsumerState<LicenceInfo> createState() => _LicenceInfoState();
}

class _LicenceInfoState extends ConsumerState<LicenceInfo> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final screenWidth = media.width;
    final screenHeight = media.height;
    final licenceWithSubcategories = ref.watch(licenceSubCategsProvider);
    final currentLocal = ref.watch(localeProvider);
    return Scaffold(
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: media.height),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  my_appbar_widget_main(media: media, onTap: () {}),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 25,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        top_title_texts(
                          text1: S().mainText,
                          slesh1: ' /',
                          slesh2: '',
                          color1: textDarkBlueColor,
                          color: primaryColor,
                          slesh3: '',
                          text4: S.of(context).licenceInfo,
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        bolshoy_zagolovok(title: S().licenceInfo),
                        SizedBox(height: screenHeight * 0.02),
                        licenceWithSubcategories.when(
                          data: (licencesWithSubs) {
                            return Column(
                              children: [
                                ...List.generate(licencesWithSubs.length, (
                                  index,
                                ) {
                                  final licence =
                                      licencesWithSubs[index].licence;
                                  final subCats =
                                      licencesWithSubs[index].subcategories;

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 20),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => EachLicencePage(
                                                  licenceInfo: licence,
                                                  index: index,
                                                  subCategories:
                                                      subCats, // передаём сюда
                                                ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          // border: Border.all(),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          color: Colors.white,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 20,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                licence.getTextN(currentLocal!),
                                                style: TextStyle(
                                                  fontSize: screenWidth * 0.03,
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.02,
                                              ),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.person,
                                                    size: screenWidth * 0.05,
                                                    color: primaryColor,
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.018,
                                                  ),
                                                  Text(
                                                    licence.getTextD(
                                                      currentLocal,
                                                    ),
                                                    style: TextStyle(
                                                      fontSize:
                                                          screenWidth * 0.029,
                                                      color: textGreyColor,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.02,
                                              ),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.location_on_outlined,
                                                    size: screenWidth * 0.05,
                                                    color: primaryColor,
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.018,
                                                  ),

                                                  SizedBox(
                                                    width: screenWidth * 0.75,
                                                    child: Text(
                                                      licence.getTextA(
                                                        currentLocal,
                                                      ),
                                                      maxLines: 3,
                                                      style: TextStyle(
                                                        overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize:
                                                            screenWidth * 0.029,
                                                        color: textGreyColor,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.02,
                                              ),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.edit_document,
                                                    size: screenWidth * 0.05,
                                                    color: primaryColor,
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.018,
                                                  ),
                                                  Text(
                                                    S
                                                        .of(context)
                                                        .documentscountLicence(
                                                          licence.documentsCount
                                                              .toString(),
                                                        ),
                                                    style: TextStyle(
                                                      fontSize:
                                                          screenWidth * 0.029,
                                                      color: textGreyColor,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.02,
                                              ),

                                              DottedLine(
                                                dashLength: 4,
                                                dashGapLength: 6,
                                                lineThickness: 2,
                                                dashColor: Colors.grey,
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.02,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SizedBox(width: 60),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          // border: Border.all(),
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              Colors
                                                                  .lightBlue[100],
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                3.0,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .arrow_downward,
                                                            size: 15,
                                                            color: Colors.blue,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width:
                                                            screenWidth * 0.01,
                                                      ),
                                                      Text(
                                                        licence
                                                            .totalApplicationCount
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                              0.02,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.03,
                                                  ),

                                                  Row(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          // border: Border.all(),
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              Colors
                                                                  .orangeAccent[100],
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                3.0,
                                                              ),
                                                          child: Icon(
                                                            Icons.circle,
                                                            size: 15,
                                                            color:
                                                                Colors.orange,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width:
                                                            screenWidth * 0.01,
                                                      ),
                                                      Text(
                                                        licence
                                                            .reviewApplicationsCount
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                              0.02,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.03,
                                                  ),

                                                  Row(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          // border: Border.all(),
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              const Color.fromARGB(
                                                                255,
                                                                236,
                                                                191,
                                                                187,
                                                              ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                3.0,
                                                              ),
                                                          child: Icon(
                                                            Icons.close,
                                                            size: 15,
                                                            color: Colors.red,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width:
                                                            screenWidth * 0.01,
                                                      ),
                                                      Text(
                                                        licence
                                                            .rejectedApplicationsCount
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                              0.02,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width: screenWidth * 0.03,
                                                  ),

                                                  Row(
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          // border: Border.all(),
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              Colors
                                                                  .greenAccent[100],
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                3.0,
                                                              ),
                                                          child: Icon(
                                                            Icons.done,
                                                            size: 15,
                                                            color: Colors.green,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width:
                                                            screenWidth * 0.01,
                                                      ),
                                                      Text(
                                                        licence
                                                            .confirmedApplicationsCount
                                                            .toString(),
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                              0.02,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            );
                          },
                          error:
                              (error, st) =>
                                  Center(child: Text('Error: $error')),
                          loading:
                              () => Center(child: CircularProgressIndicator()),
                        ),
                      ],
                    ),
                  ),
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
