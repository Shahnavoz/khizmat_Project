import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/providers/my_application_provider.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/delete_dialog_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/profile_detail_info_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

import '../../data/models/full_application_info_model.dart' show Data;

class MyApplicationsPage extends ConsumerStatefulWidget {
  const MyApplicationsPage({super.key});

  @override
  ConsumerState<MyApplicationsPage> createState() => _MyApplicationsPageState();
}

class _MyApplicationsPageState extends ConsumerState<MyApplicationsPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final asyncApplication = ref.watch(profileFullApplicationProvider);
    final currentLocal = ref.watch(localeProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: asyncApplication.when(
        data: (application) {
          final myApplication =
              application.myApplication.values
                  .expand((myApplication) => myApplication)
                  .toList();
          final List<Data> fullInfo =
              application.fullInfo.values.map((detail) => detail.data).toList();
          return Column(
            children: [
              top_title_texts(
                text1: S().mainText,
                slesh1: '/',
                slesh2: '/',

                text4: S().moyi_zayavki,
                text2: S().profile,
                slesh3: '',
                color: primaryColor,
                color1: Colors.grey,
              ),
              SizedBox(height: size.height35),
              bolshoy_zagolovok(
                title: S().moyi_zayavki,
                fontSize: size.fontSize34,
              ),
              SizedBox(height: size.height15),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size.borderRadiusSize25),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 1),
                      color: Colors.grey[200]!,
                      spreadRadius: 15,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width50,
                    vertical: size.height25,
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          myShowModalBottomSheetForApplication(
                            context,
                            fullInfo[index],
                            index,
                            ref,
                          );
                        },
                        child: Row(
                          children: [
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.network(
                                  myApplication[index].category.iconId,
                                  width: size.imageSize100,
                                ),
                                SizedBox(width: size.width20),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      myApplication[index].category.title
                                          .getText(currentLocal),
                                      style: TextStyle(
                                        fontSize: size.fontSize18,
                                        color: primaryColor,
                                      ),
                                    ),
                                    SizedBox(width: size.width30),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              S.of(context).nomerZayavki,
                                              style: TextStyle(
                                                fontSize: size.fontSize16,
                                              ),
                                            ),
                                            Text(
                                              myApplication[index].id
                                                  .toString(),
                                              style: TextStyle(
                                                fontSize: size.fontSize16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(width: size.width30),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              S.of(context).dataZayavki,
                                              style: TextStyle(
                                                fontSize: size.fontSize16,
                                              ),
                                            ),
                                            Text(
                                              myApplication[index]
                                                  .registrationDate,
                                              style: TextStyle(
                                                fontSize: size.fontSize16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: size.height20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: size.screenWidth * 0.5,
                                          child: Text(
                                            myApplication[index].document
                                                .getText(currentLocal),
                                            style: TextStyle(
                                              fontSize: size.fontSize18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: size.height18),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              width: size.screenWidth * 0.40,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Colors.grey[600]!,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      size.borderRadiusSize15,
                                                    ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  10,
                                                ),
                                                child: Text(
                                                  myApplication[index]
                                                      .applicationType
                                                      .title
                                                      .getText(currentLocal),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.grey[700],
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: size.fontSize14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: size.height15),
                                            Container(
                                              width: size.screenWidth * 0.40,

                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Colors.blue,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      size.borderRadiusSize25,
                                                    ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  5,
                                                ),
                                                child: Text(
                                                  myApplication[index]
                                                      .status
                                                      .title
                                                      .getText(currentLocal),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.blue,
                                                    fontSize: size.fontSize14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(width: size.width200),
                                        IconButton(
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return Dialog(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  child: SizedBox(
                                                    width: media.width * 0.8,
                                                    child: DeleteDialogPage(),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          icon: Icon(
                                            Icons.delete_outline,
                                            size: size.iconSize40,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                // Text(
                                //   profileElements[index]['text'],
                                //   style: TextStyle(fontSize: size.fontSize20),
                                // ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    itemCount: 1,
                  ),
                ),
              ),
            ],
          );
        },
        error: (error, st) => Center(child: Text('Error:$error')),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
