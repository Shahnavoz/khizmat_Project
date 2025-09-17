import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/models/full_application_info_model.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_icon_positioned.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';

class MonitoringProccesPage extends ConsumerStatefulWidget {
  final Data fullInfo;
  final int index;
  const MonitoringProccesPage({
    super.key,
    required this.fullInfo,
    required this.index,
  });

  @override
  ConsumerState<MonitoringProccesPage> createState() =>
      _MonitoringProccesPageState();
}

class _MonitoringProccesPageState extends ConsumerState<MonitoringProccesPage> {
  @override
  Widget build(BuildContext context) {
    final currentLocale = ref.watch(localeProvider);
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: media.height / 1.9,
          decoration: BoxDecoration(
            border: Border.all(),
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width25,
              vertical: size.height18,
            ),
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Документы', style: withPrimaryColorTextStyle(size)),
                    SizedBox(height: size.height18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: size.screenWidth * 0.10,
                          child: Text('Организации', style: rowTextStyle(size)),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.10,
                          child: Text('Статус', style: rowTextStyle(size)),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.10,
                          child: Text('От', style: rowTextStyle(size)),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.10,
                          child: Text('До', style: rowTextStyle(size)),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.13,
                          child: Text(
                            'Скачать файл',
                            style: rowTextStyle(size),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height18),

                    Container(
                      decoration: BoxDecoration(
                        // border: Border.all(),
                        borderRadius: BorderRadius.circular(
                          size.borderRadiusSize25,
                        ),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 3,
                            blurRadius: 3,
                            color: Colors.grey[200]!,
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width20,
                          vertical: size.height18,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: size.screenWidth * 0.10,
                              child: Text(
                                widget
                                    .fullInfo
                                    .documents[widget.index]
                                    .organization
                                    .ru,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.10,
                              child: Text(
                                widget
                                            .fullInfo
                                            .documents[widget.index]
                                            .status ==
                                        'EXPIRED'
                                    ? ''
                                    : widget
                                        .fullInfo
                                        .documents[widget.index]
                                        .status,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.12,
                              child: Text(
                                widget.fullInfo.documents[widget.index].date,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.10,
                              child: Text(
                                widget
                                    .fullInfo
                                    .documents[widget.index]
                                    .deadline,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.10,
                              child: Text(
                                widget.fullInfo.documents[widget.index].file !=
                                        null
                                    ? widget.fullInfo.documents[widget.index]
                                        .toString()
                                    : '',
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize18,
                                ),
                                maxLines: 3,
                              ),
                            ),

                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height25),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Журнал изменений',
                      style: withPrimaryColorTextStyle(size),
                    ),
                    SizedBox(height: size.height18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: size.screenWidth * 0.13,
                          child: Text(
                            'Пользователь',
                            style: rowTextStyle(size),
                          ),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.13,
                          child: Text(
                            'Старый статус',
                            style: rowTextStyle(size),
                          ),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.13,
                          child: Text(
                            'Текущий статус',
                            style: rowTextStyle(size),
                          ),
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.10,
                          child: Text('Дата', style: rowTextStyle(size)),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height18),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          size.borderRadiusSize25,
                        ),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 3,
                            blurRadius: 3,
                            color: Colors.grey[200]!,
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: size.height18,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: size.screenWidth * 0.12,
                              child: Text(
                                widget.fullInfo.actionLog[widget.index].user,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.13,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: primaryColor,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    size.borderRadiusSize55,
                                  ),
                                  color: Color(0xFFeafff3),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 6,
                                  ),
                                  child: Center(
                                    child: Text(
                                      widget
                                          .fullInfo
                                          .actionLog[widget.index]
                                          .oldReviewStatus
                                          .title
                                          .ru,
                                      style: withPrimaryColorTextStyle(size),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.15,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.blue,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    size.borderRadiusSize25,
                                  ),
                                  color: Color(0xFFeaf5ff),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 0,
                                  ),
                                  child: Text(
                                    widget
                                        .fullInfo
                                        .actionLog[widget.index]
                                        .reviewStatus
                                        .title
                                        .ru,
                                    style: TextStyle(
                                      fontSize: size.fontSize14,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 2,
                              height: size.height45,
                              color: Colors.grey[400],
                            ),
                            SizedBox(
                              width: size.screenWidth * 0.10,
                              child: Text(
                                widget.fullInfo.createdAt,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  fontSize: size.fontSize14,
                                ),
                                maxLines: 3,
                              ),
                            ),
                            // Container(
                            //   width: 2,
                            //   height: size.height45,
                            //   color: Colors.grey[400],
                            // ),
                            // SizedBox(
                            //   width: size.screenWidth * 0.10,
                            //   child: Text(
                            //     'data,data,data',
                            //     style: TextStyle(
                            //       overflow: TextOverflow.ellipsis,
                            //       fontSize: size.fontSize18,
                            //     ),
                            //     maxLines: 3,
                            //   ),
                            // ),

                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                            // Text('data,data,data,data,data'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        close_icon_positioned(context: context),
      ],
    );
  }

  TextStyle rowTextStyle(AdaptiveSize size) {
    return TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: size.fontSize14,
      color: Color(0xFF00505a),
    );
  }

  TextStyle deleteTextStyle(AdaptiveSize size) {
    return TextStyle(
      fontSize: size.fontSize18,
      fontWeight: FontWeight.w500,
      color: Colors.grey[500],
    );
  }

  TextStyle withPrimaryColorTextStyle(AdaptiveSize size) {
    return TextStyle(
      fontSize: size.fontSize14,
      fontWeight: FontWeight.w500,
      color: primaryColor,
    );
  }
}
