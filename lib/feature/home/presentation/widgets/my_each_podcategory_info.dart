import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcateg_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/subcategory_spezialization_model.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/poluchit_uslugu_page.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/circle_container_with_number.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/drop_down_list.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_info_document.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_button_not_positioned.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

myShowModalBottomSheet(
  BuildContext context,
  SubcategoryByDocumentIdModel subCategory,
  List<Specialization> specializations,
  List<Requirement> requrements,
  WidgetRef ref,
  int index,
  // EachModalInfo modalInfo,
) {
  // final media = MediaQuery.of(context).size;
  final size = AdaptiveSize(context);
  final subInfoDoc = subCategory.data.document;
  final subInfoData = subCategory.data;
  final currentLocal = ref.watch(localeProvider);
  return showModalBottomSheet(
    // barrierColor: Colors.green,
    useSafeArea: true,
    isDismissible: false,
    isScrollControlled: true,
    context: context,
    builder: (context) {
      return FractionallySizedBox(
        heightFactor: 0.99,
        child: Container(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width20,
                    vertical: size.height20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.network(
                                subInfoDoc.icon,
                                width: size.imageSize100,
                              ),
                              SizedBox(width: 15),
                              SizedBox(
                                width: size.screenWidth * 0.45,
                                child: Text(
                                  subInfoDoc.title.getText(currentLocal),
                                  maxLines: 2,
                                  style: TextStyle(
                                    fontSize: size.fontSize20,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          close_button_not_positioned(),
                        ],
                      ),
                      SizedBox(height: size.height20),

                      MyButton1(
                        text: S.of(context).getService,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => PoluchitUsluguPage(
                                    documentId: subInfoDoc.id,
                                    index: index,
                                  ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: size.fontSize18),

                      my_info_document(
                        textwidth: size.screenWidth * 0.6,
                        height: size.height100,
                        upText: S.of(context).documentType,
                        size: size.fontSize18,
                        downText: subInfoDoc.typeTitle.getText(currentLocal),
                      ),
                      SizedBox(height: size.fontSize18),

                      my_info_document(
                        textwidth: size.screenWidth * 0.6,
                        height: size.height100,
                        upText: S.of(context).Sbor,
                        size: size.fontSize18,
                        downText:
                            subInfoData.serviceCost != "0"
                                ? subInfoData.serviceCost!
                                : S.of(context).neImeetsa,
                      ),
                      SizedBox(height: size.fontSize18),

                      my_info_document(
                        textwidth: size.screenWidth * 0.6,
                        height: size.height100,
                        upText: S.of(context).servicedate,
                        size: size.fontSize18,
                        downText:
                            subInfoData.reviewTime != 0
                                ? S().subinfodataWorkingDays(
                                  subInfoData.reviewTime,
                                )
                                : S.of(context).onlineMgnovenno,
                      ),
                      SizedBox(height: size.fontSize18),
                    ],
                  ),
                ),
                DetailInfoTile(
                  dropDTitle: S.of(context).detailInfo,
                  fontsize: size.fontSize18,
                  children: [
                    _buildRow(
                      S.of(context).upolnomocheniOrgan,
                      subInfoData.organization.getText(currentLocal),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 1,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S.of(context).zayaviteli,
                      subInfoData.applicantType!.getText(currentLocal),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 1,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S().servicedate,
                      subInfoData.reviewTime != 0
                          ? S
                              .of(context)
                              .subinfodataWorkingDays(subInfoData.reviewTime)
                          : S().onlineMgnovenno,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 1,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S.of(context).gosPoshlina,
                      subInfoData.usageFee == false
                          ? S().neImeetsa
                          : S.of(context).imeetsa,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 0.8,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S.of(context).srokDeystviya,
                      subInfoData.expiryDate != 0
                          ? S
                              .of(context)
                              .expirydate(subInfoData.expiryDate.toString())
                          : S.of(context).neogranicheno,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 0.8,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S.of(context).monthlySbor,
                      subInfoData.automaticGive == false
                          ? S.of(context).nePrimenyaetsa
                          : S.of(context).primenyaetsa,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 0.8,
                        dashColor: primaryColor,
                      ),
                    ),
                    _buildRow(
                      S.of(context).podverghdayushiyDoc,
                      subInfoData.documentNumber == '0'
                          ? '(${subInfoData.documentDate!.day}.${subInfoData.documentDate!.month.toString().padLeft(2, "0")}.${subInfoData.documentDate!.year})'
                          : '${subInfoData.documentNumber} (${subInfoData.documentDate!.day}.${subInfoData.documentDate!.month.toString().padLeft(2, "0")}.${subInfoData.documentDate!.year})',
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 0.8,
                        dashColor: primaryColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        openUrl(
                          subInfoData.documentLink.toString(),
                          // "https://egov.tj/site/innovation/documents/details/92?lang=tg",
                        );
                      },
                      child: _buildRow(
                        S.of(context).ssilkaNaDoc,
                        subInfoData.documentLink!,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height20),

                specializations.isEmpty
                    ? SizedBox.shrink()
                    : DetailInfoTile(
                      dropDTitle: S.of(context).specialization,
                      fontsize: size.fontSize18,
                      children: [
                        ...specializations.asMap().entries.map((entry) {
                          final index = entry.key;
                          final spec = entry.value;

                          return Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: size.width20,
                                    ),
                                    child: SizedBox(width: size.width60),
                                  ),
                                  const SizedBox(width: 30),
                                  Expanded(
                                    child:
                                        spec.description
                                                .getText(currentLocal)
                                                .isNotEmpty
                                            ? Text(
                                              spec.name.getText(currentLocal),
                                              style: TextStyle(
                                                fontSize: size.fontSize14,
                                              ),
                                              maxLines: 3,
                                            )
                                            : SizedBox.shrink(),
                                  ),
                                ],
                              ),
                              SizedBox(height: size.height20),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: size.width20,
                                    ),
                                    child: circle_container_with_number(
                                      color: primaryColor,
                                      number:
                                          '${index + 1}', // порядковый номер
                                      textColor: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Text(
                                      spec.description
                                              .getText(currentLocal)
                                              .isNotEmpty
                                          ? spec.description.getText(
                                            currentLocal,
                                          )
                                          : spec.name.getText(
                                            currentLocal,
                                          ), // <-- название специализации
                                      style: TextStyle(
                                        fontSize: size.fontSize14,
                                      ),
                                      maxLines: 3,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),

                SizedBox(height: size.height18),
                specializations.isNotEmpty
                    ? DetailInfoTile(
                      dropDTitle: S.of(context).requirement,
                      fontsize: size.fontSize18,
                      children: [
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: requrements.length,
                          separatorBuilder:
                              (context, index) =>
                                  SizedBox(height: size.height18),
                          itemBuilder: (context, index) {
                            final requirement = requrements[index];
                            return Padding(
                              padding: EdgeInsets.only(left: size.width50),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  circle_container_with_number(
                                    color: primaryColor,
                                    number: '${index + 1}',
                                    textColor: Colors.white,
                                  ),
                                  SizedBox(width: size.width20),
                                  Column(
                                    children: [
                                      SizedBox(
                                        width: size.screenWidth * 0.60,
                                        child: Html(
                                          data: requirement.content.getText(
                                            currentLocal,
                                          ),
                                          style: {
                                            "p": Style(
                                              fontSize: FontSize(
                                                size.fontSize14,
                                              ),
                                              margin: Margins.symmetric(
                                                vertical: 8,
                                              ),
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            "a": Style(
                                              color: Colors.blue,
                                              textDecoration:
                                                  TextDecoration.none,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            "strong": Style(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                            "em": Style(
                                              fontStyle: FontStyle.italic,
                                              color: Colors.grey[700],
                                            ),
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    )
                    : SizedBox.shrink(),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _buildRow(String title, String value, {Color? color, double? fontsize}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontsize ?? 18,
              color: Colors.grey[600]!,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 6,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: color,
            ),
            textAlign: TextAlign.end,
          ),
        ),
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
