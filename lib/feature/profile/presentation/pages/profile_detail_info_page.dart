import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/drop_down_list.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_info_document.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/monitoring_procces_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/step_widget.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_button_not_positioned.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/models/full_application_info_model.dart' show Data;

myShowModalBottomSheetForApplication(
  BuildContext context,
  final Data fullInfo,
  int index,
  WidgetRef ref,
) async {
  final media = MediaQuery.of(context).size;
  final size = AdaptiveSize(context);
  final currentLocal=ref.watch(localeProvider);
  final sortedSteps =
      fullInfo.steps.toList()..sort((a, b) => a.position.compareTo(b.position));

  for (var step in sortedSteps[index].groups) {
    step.fields =
        step.fields.toList()..sort((a, b) => a.position.compareTo(b.position));
  }
  return showModalBottomSheet(
    useSafeArea: true,
    isDismissible: false,
    isScrollControlled: true,
    context: context,
    builder: (context) {
      return FractionallySizedBox(
        heightFactor: 0.99,
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width20,
                    vertical: size.height20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.network(
                                fullInfo.category.iconId,
                                width: size.imageSize100,
                              ),
                              SizedBox(width: 15),
                              SizedBox(
                                width: size.screenWidth * 0.45,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      fullInfo.category.title.getText(currentLocal),
                                      maxLines: 2,
                                      style: TextStyle(
                                        fontSize: size.fontSize20,
                                        overflow: TextOverflow.ellipsis,
                                        color: primaryColor,
                                      ),
                                    ),
                                    Text(
                                      fullInfo.document.getText(currentLocal),
                                      maxLines: 2,
                                      style: TextStyle(
                                        fontSize: size.fontSize20,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          close_button_not_positioned(),
                        ],
                      ),
                      SizedBox(height: size.height20),

                      Center(
                        child: MyButton1(
                          text: S.of(context).monitoringProcess,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: SizedBox(
                                    width: media.width * 0.8,
                                    child: MonitoringProccesPage(
                                      fullInfo: fullInfo,
                                      index: index,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(height: size.fontSize18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          my_info_document(
                            width: size.screenWidth * 0.23,
                            height: size.screenHeight * 0.14,
                            upText: S.of(context).status,size: size.fontSize14,
                            downText: fullInfo.status.title.getText(currentLocal),
                          ),
                          my_info_document(
                            width: size.screenWidth * 0.23,
                            height: size.screenHeight * 0.14,
                            upText: S().nomerZayavki,size: size.fontSize14,
                            downText: fullInfo.id.toString(),
                          ),
                          my_info_document(
                            width: size.screenWidth * 0.23,
                            height: size.screenHeight * 0.14,
                            upText: S().dataZayavki,size: size.fontSize14,
                            downText: fullInfo.createdAt,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: size.height25),
                      ListView.separated(
                        separatorBuilder:
                            (context, index) => SizedBox(height: size.height20),
                        itemCount: sortedSteps.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, stepIndex) {
                          final step = sortedSteps[stepIndex];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.title.getText(currentLocal),
                                style: TextStyle(
                                  fontSize: size.fontSize22,
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: size.height10),
                              DetailInfoTile(
                                dropDTitle: step.title.getText(currentLocal),fontsize: size.fontSize16,
                                children: [
                                  StepWidget(step: step),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height25),
                SizedBox(height: size.height20),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _buildRow(String title, String value, {Color? color}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: 300,
              child: Text(
                title,
                maxLines: 3,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.grey[600]!,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              child: Text(
                value,
                maxLines: 3,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: color,
                  overflow: TextOverflow.ellipsis,
                ),
                // textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        SizedBox(),
      ],
    ),
  );
}

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    print('Could not launch $url: $e');
  }
}
