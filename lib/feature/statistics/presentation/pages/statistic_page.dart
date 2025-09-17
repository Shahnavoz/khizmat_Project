import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/statistics/data/models/statistic_info_model.dart';
import 'package:khizmat_e_hukumat/feature/statistics/data/repos/statistic_info_service.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/my_progress_widget.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/statistic_container.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class StatisticPage extends ConsumerStatefulWidget {
  const StatisticPage({super.key});

  @override
  ConsumerState<StatisticPage> createState() => _StatisticPageState();
}

List<Color> colors = [Colors.blue, Colors.orange, Colors.green, Colors.red];

List<Map<String, dynamic>> information = [
  {'info': 'Поступившие заявки', 'icon': Icons.file_open, 'count': '825'},
  {
    'info': 'В процессе рассмотрения',
    'icon': Icons.file_open_outlined,
    'count': '191',
  },
  {'info': 'Завершение заявки', 'icon': Icons.file_present, 'count': '312'},
  {
    'info': 'Отклоненные заявки',
    'icon': Icons.file_present_sharp,
    'count': '322',
  },
];

class _StatisticPageState extends ConsumerState<StatisticPage> {
  @override
  void initState() {
    super.initState();

    // getStatisticInfo();
  }

  // List<StatisticInfoModel?> allData = [];
  // getStatisticInfo() async {
  //   var data = await StatisticInfoService().fetchStatisticInfo();
  //   setState(() {
  //     allData = data;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final screenWidth = media.width;
    final screenHeight = media.height;

    final size = AdaptiveSize(context);

    final asyncStatisticInfo = ref.watch(statisticInfoProvider);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: screenHeight),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 22,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        top_title_texts(
                          text1: S().mainText,
                          slesh1: ' /',
                          slesh2: '',
                          color: primaryColor,
                          color1: textGreyColor,
                          text4: S().statistics,
                          slesh3: '',
                        ),
                        SizedBox(height: screenHeight * 0.022),
                        bolshoy_zagolovok(title: S().statistics),
                        SizedBox(height: screenHeight * 0.022),

                        asyncStatisticInfo.when(
                          data: (data) {
                            return Column(
                              children: [
                                ListView.separated(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: information.length,
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          SizedBox(
                                            height: screenHeight * 0.022,
                                          ),
                                  itemBuilder: (
                                    BuildContext context,
                                    int index,
                                  ) {
                                    final statistic = data!.statuses;

                                    List<int> itemsCount = [
                                      statistic.all,
                                      statistic.inReview,
                                      statistic.completed,
                                      statistic.denied,
                                    ];
                                    return statistic_container(
                                      itemColor: colors,
                                      screenWidth: screenWidth,
                                      screenHeight: screenHeight,
                                      index: index,
                                      items: information,
                                      itemCountList: itemsCount,
                                    );
                                  },
                                ),

                                SizedBox(height: screenHeight * 00.035),
                                Container(
                                  decoration: BoxDecoration(
                                    // border: Border.all(),
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 22,
                                      vertical: 20,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          'Статистика за месяц',
                                          style: TextStyle(
                                            fontSize: screenWidth * 0.045,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: screenHeight * 00.020),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(),
                                            IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.menu,
                                                size: screenWidth * 0.042,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          width: double.infinity,
                                          height: 200,
                                          decoration: BoxDecoration(
                                            border: Border.all(),
                                          ),
                                        ),
                                        SizedBox(height: screenHeight * 00.020),

                                        Row(
                                          children: [
                                            small_color_widget(
                                              color: Colors.blue,
                                            ),
                                            SizedBox(width: 15),
                                            Text(
                                              'Подробная статистика',
                                              style: TextStyle(
                                                fontSize: screenWidth * 0.028,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: screenHeight * 00.020),

                                        Row(
                                          children: [
                                            small_color_widget(
                                              color: Colors.orange,
                                            ),
                                            SizedBox(width: 15),
                                            Text(
                                              'В процессе рассмотрения',
                                              style: TextStyle(
                                                fontSize: screenWidth * 0.028,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: screenHeight * 0.020),

                                        Row(
                                          children: [
                                            Row(
                                              children: [
                                                small_color_widget(
                                                  color: Colors.red,
                                                ),
                                                SizedBox(width: 15),
                                                Text(
                                                  'Отклоненные заявки',
                                                  style: TextStyle(
                                                    fontSize:
                                                        screenWidth * 0.028,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              width: screenWidth * 0.055,
                                            ),
                                            Row(
                                              children: [
                                                small_color_widget(
                                                  color: Colors.green,
                                                ),
                                                SizedBox(width: 15),
                                                Text(
                                                  'Завершение заявки',
                                                  style: TextStyle(
                                                    fontSize:
                                                        screenWidth * 0.028,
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

                                SizedBox(height: screenHeight * 0.020),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 22,
                                      vertical: 20,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'По категориям',
                                          style: TextStyle(
                                            fontSize: screenWidth * 0.046,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: screenHeight * 0.020),
                                        ListView.separated(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            final info =
                                                data!
                                                    .categories[index]
                                                    .category;

                                            print(info);
                                            return Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Image.network(
                                                  info.iconId,
                                                  width: size.imageSize100,
                                                ),
                                                SizedBox(
                                                  width: screenWidth * 0.040,
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: size.width200,
                                                      child: Text(
                                                        info.title.ru,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                              0.032,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          overflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: screenWidth / 1.9,
                                                      child: MyProgressWidget(
                                                        requests:
                                                            data!
                                                                .categories[index]
                                                                .count,
                                                        progress:
                                                            data
                                                                .categories[index]!
                                                                .percent /
                                                            100,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            );
                                          },
                                          separatorBuilder:
                                              (context, index) => SizedBox(
                                                height: screenHeight * 0.042,
                                              ),
                                          itemCount: data!.categories.length,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                          error:
                              (error, stackTrace) =>
                                  Center(child: Text(error.toString())),
                          loading:
                              () => Center(child: CircularProgressIndicator()),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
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

class small_color_widget extends StatelessWidget {
  final Color color;
  const small_color_widget({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            offset: Offset(1, 1),
            blurRadius: 3,
            spreadRadius: 3,
            color: color,
          ),
        ],
      ),
    );
  }
}
