import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/news/data/models/news_model.dart';
import 'package:khizmat_e_hukumat/feature/news/data/providers/news_provider.dart';
import 'package:khizmat_e_hukumat/feature/news/data/repos/news_service.dart';
import 'package:khizmat_e_hukumat/feature/news/presentation/pages/each_news_page.dart';
import 'package:khizmat_e_hukumat/feature/news/presentation/widgets/const_styles.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class NewsPage extends ConsumerStatefulWidget {
  const NewsPage({super.key});

  @override
  ConsumerState<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends ConsumerState<NewsPage> {
  final ScrollController _controller = ScrollController();
  // final NewsService _service = NewsService();

  // List<Content> contents = [];
  // int currentPage = 0;
  // int totalPages = 1; //nacha lnoye znacheniye
  // bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // первая загрузка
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

  // bool hasNextPage() {
  //   return currentPage < totalPages;
  // }

  // Future<void> _loadPage() async {
  //   setState(() => isLoading = true);

  //   final response = await _service.getNewsContent(page: currentPage, size: 6);

  //   setState(() {
  //     contents.addAll(response!.content);
  //     currentPage++;
  //     totalPages = response.totalPages;
  //     isLoading = false;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final screenWidth = media.width;
    final screenHeight = media.height;

    final newsAsync = ref.watch(newsContentProvider);
    final state = ref.watch(newsNotifierProvider);
    final currentLocal = ref.watch(localeProvider);

    return Scaffold(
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
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.06, // примерно 24
                      vertical: screenHeight * 0.04, // примерно 35
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        top_title_texts(
                          text1: S().mainText,
                          color: primaryColor,
                          color1: Color(0xFF787878),
                          text4: S.of(context).news,
                          slesh1: '/',
                          slesh2: '',
                          slesh3: '',
                        ),
                        SizedBox(height: screenHeight * 0.025), // примерно 20
                        bolshoy_zagolovok(title: S().news),
                        SizedBox(height: screenHeight * 0.025),

                        Column(
                          children: [
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              controller: _controller,
                              itemBuilder: (context, index) {
                                if (index < state.contents.length) {
                                  final content = state.contents[index];
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      bottom: screenHeight * 0.033,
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
                                          screenWidth * 0.05,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Image.asset(
                                              'assets/images/certif.png',
                                              height:
                                                  screenHeight *
                                                  0.06, // адаптивно
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.015,
                                            ),
                                            Text(
                                              content.updatedAt.toString(),
                                              style: TextStyle(
                                                fontSize: screenWidth * 0.022,
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.015,
                                            ),
                                            Text(
                                              content.getText(currentLocal!),
                                              style: TextStyle(
                                                fontSize: screenWidth * 0.04,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.015,
                                            ),
                                            Text(
                                              content.getTextD(currentLocal),
                                              style: TextStyle(
                                                fontSize: screenWidth * 0.03,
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
                            // ...List.generate(contents.length, (index) {

                            //   final news = contents[index];
                            //   return
                            // }),
                          ],
                        ),

                        // newsAsync.when(
                        //   data: (value) {
                        //     return
                        //   },
                        //   error: (error, s) => Center(child: Text('Error: $error')),
                        //   loading: () => Center(child: CircularProgressIndicator()),
                        // ),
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
