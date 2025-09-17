import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/consts/link_helper.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/policy/data/proividers/policy_provider.dart';
import 'package:khizmat_e_hukumat/feature/reestr/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

class PolicyPage extends ConsumerStatefulWidget {
  const PolicyPage({super.key});

  @override
  ConsumerState<PolicyPage> createState() => _PolicyPageState();
}

class _PolicyPageState extends ConsumerState<PolicyPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final asyncPolicy = ref.watch(policyProvider);
    final currentLocal=ref.watch(localeProvider);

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
                    child: asyncPolicy.when(
                      data: (value) {
                        final policyInfo = value!.data;
                        return Column(
                          children: [
                            top_title_texts(
                              text1: S().mainText,
                              slesh1: '/',
                              text4: S.of(context).privatePolicy,
                              slesh2: '',
                              slesh3: '',
                              color: primaryColor,
                            ),
                            SizedBox(height: size.height20),
                            HtmlWidget(
                              policyInfo.getTextD(currentLocal!),
                              textStyle: TextStyle(
                                fontSize: 18, // базовый размер текста
                                color: Colors.black, // базовый цвет
                                height: 1.5, // межстрочный интервал
                              ),
                              customStylesBuilder: (element) {
                                switch (element.localName) {
                                  case 'h2':
                                    return {
                                      'color': 'black',
                                      'font-weight': 'bold',
                                      'font-size': '25px',
                                      'margin': '10px 0',
                                    };
                                  case 'p':
                                    return {
                                      'text-align':
                                          element.classes.contains(
                                                'ql-align-justify',
                                              )
                                              ? 'justify'
                                              : 'left',
                                      'font-size': '16px',
                                    };
                                  case 'table':
                                    return {
                                      'border': '1px solid black',
                                      'border-collapse': 'collapse',
                                      'width': '100%',

                                    };
                                  case 'a':
                                    return {'color': "blue"};
                                  case 'td':
                                  case 'th':
                                  case 'span':
                                    return {
                                      'border': '1px solid #ccc',

                                      'padding': '5px',
                                      // 'background-color': 'transparent',
                                      // 'color': 'transparent', // переопределяем цвет
                                    };
                                }
                                return null;
                              },

                              onTapUrl: (url) {
                                LinkHelper.openLink(
                                  url,
                                ); // открываем ссылку в браузере
                                return true; // чтобы виджет не обрабатывал ссылку сам
                              },

                              // Абзацы
                            ),
                            SizedBox(height: size.height20),
                          ],
                        );
                      },
                      error:
                          (error, stackTrace) =>
                              Center(child: Text('Error: $error')),
                      loading: () => Center(child: CircularProgressIndicator()),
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
