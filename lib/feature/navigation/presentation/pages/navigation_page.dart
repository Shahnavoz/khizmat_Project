import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_circle_menu_item.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/my_list_tile.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/profile_drop_down.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/text_with_divider.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class NavigationPage extends ConsumerWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = AdaptiveSize(context);
    final currentLocale = ref.watch(localeProvider);
    final media = MediaQuery.of(context).size;
    final isTablet = media.width > 600;

    // Тексты формируются динамически через S.of(context)
    final items = [
      {'icon': Icons.home_outlined, 'text': S.of(context).mainText},
      {'icon': Icons.newspaper, 'text': S.of(context).news},
      {'icon': Icons.list, 'text': S.of(context).licenceInfo},
      // {'icon': Icons.graphic_eq, 'text': S.of(context).statistics},
    ];

    final serviceItems = [
      {'icon': Icons.star_border, 'text': S.of(context).popularServices},
      {'icon': Icons.list_alt, 'text': S.of(context).categorii},
    ];

    final helpItems = [
      {'icon': Icons.help, 'text': S.of(context).instruction},
      {'icon': Icons.policy, 'text': S.of(context).privatePolicy},
      {'icon': Icons.contact_page, 'text': S.of(context).contacts},
    ];

    final navigationItems = [
      S.of(context).mainText,
      S.of(context).news,
      S.of(context).licenceInfo,
      S.of(context).statistics,
      S.of(context).popularServices,
      S.of(context).categorii,
      S.of(context).instruction,
      S.of(context).privatePolicy,
      S.of(context).contacts,
    ];

    final servicesPages = [
      S.of(context).popularServices,
      S.of(context).categorii,
    ];
    final helpPages = [
      S.of(context).instruction,
      S.of(context).privatePolicy,
      S.of(context).contacts,
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF00345a), Color(0xFF529b6f)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/logo-white_gerb.svg',
                      width: media.width * 0.45,
                    ),
                    Row(
                      children: [
                        CustomDropdownButton(),
                        SizedBox(width: size.width20),
                        Align(
                          alignment: Alignment.topRight,
                          child: Container(
                            width: isTablet ? 30 : 30,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white),
                              shape: BoxShape.circle,
                            ),
                            child: DropdownButtonHideUnderline(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.transparent, // фон выбранного элемента
                                ),
                                child: DropdownButton<Locale>(
                                  value: currentLocale,
                                  borderRadius: BorderRadius.circular(size.borderRadiusSize55),
                                  isExpanded: true,
                                  dropdownColor:
                                      Colors.white, // фон открытого списка
                                  icon: SizedBox.shrink(),
                                  items:
                                      S.delegate.supportedLocales.map((locale) {
                                        return DropdownMenuItem<Locale>(
                                          value: locale,
                                          child: Center(
                                            child: Text(
                                              _getLanguageName(
                                                locale.languageCode,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color:
                                                    Colors
                                                        .black, // цвет текста в списке
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                  onChanged: (newLocale) {
                                    if (newLocale != null) {
                                      ref
                                          .read(localeProvider.notifier)
                                          .setLocale(newLocale);
                                    }
                                  },
                                  selectedItemBuilder: (context) {
                                    // кастомный виджет выбранного элемента
                                    return S.delegate.supportedLocales.map((
                                      locale,
                                    ) {
                                      return Center(
                                        child: Text(
                                          _getLanguageName(locale.languageCode),
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color:
                                                Colors
                                                    .white, // цвет выбранного элемента
                                          ),
                                        ),
                                      );
                                    }).toList();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: size.width20),
                        my_circle_menu_item(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          icon: Icons.close,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text_with_divider(text: S.of(context).navigation),
                        my_list_tile(
                          items: items,
                          height: 200,
                          navigationItems: navigationItems,
                        ),
                        const SizedBox(height: 25),
                        text_with_divider(text: S.of(context).services),
                        my_list_tile(
                          items: serviceItems,
                          height: 160,
                          navigationItems: servicesPages,
                        ),
                        text_with_divider(text: S.of(context).help),
                        my_list_tile(
                          items: helpItems,
                          height: 200,
                          navigationItems: helpPages,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildSocialBottomBar(context,size),
    );
  }

  Widget _buildSocialBottomBar(BuildContext context,AdaptiveSize size) {
    return Container(
      height: 200,
      decoration: const BoxDecoration(color: Colors.transparent),
      child: Padding(
        padding: const EdgeInsets.only(top: 25),
        child: Column(
          children: [
            Text(
              S.of(context).WeAreInSocialMedia,
              style: TextStyle(fontSize: size.fontSize14, color: Colors.grey[400]),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: index == 1 ? 8 : 0,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child:  Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.telegram_outlined,
                        color: Colors.white,
                        size: size.iconSize35,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'ru':
        return 'RU';
      case 'en':
        return 'EN';
      case 'fr':
        return 'TJ';
      default:
        return "";
    }
  }
}
