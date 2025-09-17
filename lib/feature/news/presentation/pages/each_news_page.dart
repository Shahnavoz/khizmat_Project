import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/news/data/models/news_model.dart';
import 'package:khizmat_e_hukumat/feature/news/data/providers/news_provider.dart';
import 'package:khizmat_e_hukumat/feature/news/data/repos/news_service.dart';
import 'package:khizmat_e_hukumat/feature/news/presentation/pages/news_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class EachNewsPage extends ConsumerStatefulWidget {
  final Content newsContent;
  const EachNewsPage({super.key, required this.newsContent});

  @override
  ConsumerState<EachNewsPage> createState() => _EachNewsPageState();
}

class _EachNewsPageState extends ConsumerState<EachNewsPage> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(newsNotifierProvider.notifier).loadNextPage();
    });

    // слушаем скролл
    _controller.addListener(() {
      final notifier = ref.read(newsNotifierProvider.notifier);
      if (_controller.position.pixels >=
              _controller.position.maxScrollExtent - 200 &&
          notifier.hasNextPage &&
          !ref.read(newsNotifierProvider).isLoading) {
        notifier.loadNextPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final newsContent = ref.watch(newsContentProvider);
    final currentLocale=ref.watch(localeProvider);

    final state = ref.watch(newsNotifierProvider);

    return Scaffold(
      backgroundColor: Color(0xFFeafaff),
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
              padding: EdgeInsets.symmetric(
                horizontal: size.width25,
                vertical: size.height20,
              ),
              child: Column(
                children: [
                  top_title_texts(
                    text1: S().mainText,
                    color: primaryColor,
                    color1: Colors.grey[600],
                    slesh1: '/',
                    text2: S().news,
                    text3: '',
                    slesh3: '',
                    onTapT2: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NewsPage()),
                      );
                    },
                    slesh2: '/',
                    text4: widget.newsContent.getText(currentLocale!),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width30,
                      vertical: size.height35,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width30,
                              vertical: size.height20,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  'assets/images/certif.png',
                                  width: 80,
                                ),
                                SizedBox(height: size.height20),
                                Text(
                                  widget.newsContent.getText(currentLocale),
                                  style: TextStyle(
                                    fontSize: size.screenWidth * 0.04,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: size.height20),
                                Text(
                                  widget.newsContent.updatedAt.toString(),
                                  style: TextStyle(
                                    fontSize: size.fontSize18,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                SizedBox(height: size.height20),
                                Text(
                                  widget.newsContent.getTextD(currentLocale),
                                  style: TextStyle(
                                    fontSize: size.fontSize18,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: size.height20),

                        bolshoy_zagolovok(title: S.of(context).otherNews),

                        SizedBox(height: size.height20),

                        ListView.separated(
                          controller: _controller,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            if (index < state.contents.length) {
                              final content = state.contents[index];

                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: size.screenHeight * 0.033,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => EachNewsPage(
                                              newsContent: content,
                                            ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(
                                      size.screenWidth * 0.05,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Image.asset(
                                          'assets/images/certif.png',
                                          height:
                                              size.screenHeight *
                                              0.06, // адаптивно
                                        ),
                                        SizedBox(
                                          height: size.screenHeight * 0.015,
                                        ),
                                        Text(
                                          content.updatedAt.toString(),
                                          style: TextStyle(
                                            fontSize: size.screenWidth * 0.022,
                                          ),
                                        ),
                                        SizedBox(
                                          height: size.screenHeight * 0.015,
                                        ),
                                        Text(
                                          content.getText(currentLocale),
                                          style: TextStyle(
                                            fontSize: size.screenWidth * 0.04,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(
                                          height: size.screenHeight * 0.015,
                                        ),
                                        Text(
                                          content.getTextD(currentLocale),
                                          style: TextStyle(
                                            fontSize: size.screenWidth * 0.03,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              if (state.isLoading) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              } else if (!ref
                                  .read(newsNotifierProvider.notifier)
                                  .hasNextPage) {
                                return SizedBox.shrink();
                              } else {
                                return SizedBox.shrink();
                              }
                            }
                          },

                          separatorBuilder:
                              (context, index) => SizedBox(height: 15),
                          itemCount: state.contents.length + 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
