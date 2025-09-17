import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_each_podcategory_info.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/reestr/data/providers/reestr_info_provider.dart';
import 'package:khizmat_e_hukumat/feature/reestr/presentation/pages/certificate_detail_info_page.dart';
import 'package:khizmat_e_hukumat/feature/reestr/presentation/widgets/pagination_widget.dart';

class ReestrPage extends ConsumerStatefulWidget {
  const ReestrPage({super.key});

  @override
  ConsumerState<ReestrPage> createState() => _ReestrPageState();
}

class _ReestrPageState extends ConsumerState<ReestrPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final screenWidth = media.width;
    final screenHeight = media.height;
    final asynReestr = ref.watch(reestrInfoProvider);
    return Scaffold(
      backgroundColor: Colors.grey[200],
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
                      horizontal: 28,
                      vertical: 25,
                    ),
                    child: Column(
                      children: [
                        asynReestr.when(
                          data: (value) {
                            return ListView.separated(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: value.length,
                              separatorBuilder:
                                  (BuildContext context, int index) =>
                                      SizedBox(height: screenHeight * 0.02),
                              itemBuilder: (BuildContext context, int index) {
                                final certificate = value[index];
                                return GestureDetector(
                                  onTap: () {
                                    myShowModalBottomSheetForCertificates(
                                      context,
                                      value[index],
                                    );
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder:
                                    //         (context) =>
                                    // CertificateDetailInfoPage(
                                    //   certificate: value[index],
                                    // ),
                                    //   ),
                                    // );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      // border: Border.all(),
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 22,
                                        vertical: 25,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            certificate.category.title.ru,
                                            style: TextStyle(
                                              fontSize: screenWidth * 0.044,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(
                                            height: screenHeight * 0.011,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                '№ лицензии: ',
                                                style: TextStyle(
                                                  fontSize: screenWidth * 0.030,
                                                ),
                                              ),
                                              Text(
                                                certificate.number,
                                                style: TextStyle(
                                                  fontSize: screenWidth * 0.030,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: screenHeight * 0.014,
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              // border: Border.all(),
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              color: Colors.blue[100],
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 25,
                                                    vertical: 10,
                                                  ),

                                              child: Text(
                                                certificate.typeTitle.ru,
                                                style: TextStyle(
                                                  fontSize: screenWidth * 0.02,
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: screenHeight * 0.014,
                                          ),
                                          Text(
                                            certificate.document.ru,
                                            style: TextStyle(
                                              fontSize: screenWidth * 0.024,
                                              color: Color(0xFF7A7B7E),
                                            ),
                                          ),

                                          SizedBox(
                                            height: screenHeight * 0.005,
                                          ),
                                          Text(
                                            'от',
                                            style: TextStyle(
                                              fontSize: screenWidth * 0.024,
                                              color: Colors.blue,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(
                                            height: screenHeight * 0.005,
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Color(0xFF5eb681),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              color: Color(0xFFeafff3),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 25,
                                                    vertical: 10,
                                                  ),

                                              child: Text(
                                                'Действует',
                                                style: TextStyle(
                                                  fontSize: screenWidth * 0.02,
                                                  color: Color(0xFF5eb681),
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          error:
                              (error, st) =>
                                  Center(child: Text(error.toString())),
                          loading:
                              () => Center(child: CircularProgressIndicator()),
                        ),

                        SizedBox(height: screenHeight * 0.019),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  SizedBox(height: screenHeight * 0.019),
                  PaginationWidget(),
                  SizedBox(height: screenHeight * 0.019),
                  my_bottom_bar_widget(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
