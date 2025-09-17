import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/home_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_icon_positioned.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/login_dialog_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_text_field.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final currentLocale = ref.watch(localeProvider);
    final media = MediaQuery.of(context).size;
    final isTablet = media.width > 600;
    print(isTablet);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Stack(
                  children: [
                    // Верхний контейнер (фон)
                    Positioned(
                      child: Container(
                        width: media.width,
                        height: media.height * 0.14,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                          color: primaryColor,
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(1, 1),
                              spreadRadius: 5,
                              blurRadius: 5,
                              color: Colors.grey.withOpacity(0.3),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 32 : 20,
                        vertical: media.height * 0.06,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Dropdown языка
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              width: 35,
                              child: DropdownButtonFormField<Locale>(
                                isExpanded: true,
                                icon: SizedBox.shrink(),
                                value: currentLocale,
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(40),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 1,horizontal: 1
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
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
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                onChanged: (Locale? newLocale) {
                                  if (newLocale != null) {
                                    ref
                                        .read(localeProvider.notifier)
                                        .setLocale(newLocale);
                                  }
                                },
                              ),
                            ),
                          ),

                          SizedBox(height: media.height * 0.2),

                          // Логотипы
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/green_icon.png',
                                width: isTablet ? 100 : 80,
                                height: isTablet ? 90 : 74,
                              ),
                              SizedBox(width: 20),
                              SvgPicture.asset(
                                'assets/icons/gerb_tj.svg',
                                width: isTablet ? 100 : 80,
                                height: isTablet ? 90 : 74,
                              ),
                            ],
                          ),

                          SizedBox(height: media.height * 0.05),

                          SizedBox(
                            width: media.width * 0.8,
                            child: Text(
                              S.of(context).agentii_inovatsiya,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isTablet ? 22 : 22,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),

                          SizedBox(height: media.height * 0.05),

                          // Кнопки входа
                          MyButton(
                            text: S.of(context).tavassuti_imzo,
                            size: 0.8,
                            onPressed: () {},
                          ),
                          SizedBox(height: 16),
                          MyButton(
                            text: S.of(context).tavassuti_email,
                            size: 0.8,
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
                                      child: LoginDialogPage(),
                                    ),
                                  );
                                },
                              );
                            },
                          ),

                          SizedBox(height: media.height * 0.04),

                          // Регистрация
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).net_akkaunt,
                                style: TextStyle(fontSize: isTablet ? 20 : 16),
                              ),
                              SizedBox(width: 4),
                              Text(
                                S.of(context).registratsiya,
                                style: TextStyle(
                                  fontSize: isTablet ? 20 : 16,
                                  color: Color(0xFF551A8B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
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
