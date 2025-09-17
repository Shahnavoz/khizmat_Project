import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/instruction/data/models/instruction_model.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/widgets/different_inst_container.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/widgets/dot_with_text.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/text_with_divider.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class InstructionDetailPage extends ConsumerStatefulWidget {
  final List<Datum> instInfo;
  final int index;
  const InstructionDetailPage({
    super.key,
    required this.instInfo,
    required this.index,
  });

  @override
  ConsumerState<InstructionDetailPage> createState() => _InstructionDetailPageState();
}

class _InstructionDetailPageState extends ConsumerState<InstructionDetailPage> {
  late List<GlobalKey> _sectionKeys;
  int _selectegStep = -1; //-1 означает, что ничего не выбрано

  @override
  void initState() {
    super.initState();

    final instructionContents =
        widget.instInfo[widget.index].instructionContentDtos;

    _sectionKeys = List.generate(
      instructionContents.length,
      (_) => GlobalKey(), // уникальный ключ для каждого раздела
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final instruction = widget.instInfo[widget.index];
    final currentLocal=ref.watch(localeProvider);

    return Scaffold(
      backgroundColor: Colors.grey[100],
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
                horizontal: size.width50,
                vertical: size.height18,
              ),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        size.borderRadiusSize25,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(1, 1),
                          color: Colors.grey[100]!,
                          spreadRadius: 15,
                          blurRadius: 5,
                        ),
                      ],
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF00345a),
                          Color(0xFF529b6f),
                          // Color(0xFF529b6f),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width30,
                        vertical: size.height20,
                      ),
                      child: Column(
                        children: [
                          bolshoy_zagolovok(
                            title: S.of(context).Glavi,
                            color: Colors.white,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: size.height10,
                            ),
                            child: Divider(color: primaryColor),
                          ),
                          widget.instInfo[widget.index].id == 1
                              ? DifferentInstContainer(
                                size: size,
                                onTap: (index) {
                                  setState(() {
                                    _selectegStep = index;
                                  });
                                  final context =
                                      _sectionKeys[index].currentContext;
                                  if (context != null) {
                                    Scrollable.ensureVisible(
                                      context,
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                },
                                selectedStep: _selectegStep,
                                dotTextColor: Colors.white,
                              )
                              : DifferentInstContainer1(
                                size: size,
                                onTap: (index) {
                                  setState(() {
                                    _selectegStep = index;
                                  });
                                  final context =
                                      _sectionKeys[index].currentContext;
                                  if (context != null) {
                                    Scrollable.ensureVisible(
                                      context,
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                },
                                selectedStep: _selectegStep,

                                dotTextColor: Colors.white,
                              ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: size.height35),
                  top_title_texts(
                    text1: S().mainText,
                    slesh1: '/',
                    slesh2: '/',
                    text2: S().help,
                    text3: S().instruction,
                    onTapT3: () {
                      Navigator.pop(context);
                    },
                    text4: S.of(context).registrationOrVkhodVCabinet,
                    slesh3: '/',
                    color: primaryColor,
                    color1: Colors.grey,
                  ),
                  SizedBox(height: size.height20),

                  bolshoy_zagolovok(
                    title: widget.instInfo[widget.index].getTextT(currentLocal!),
                    fontSize: size.fontSize34,
                  ),
                  SizedBox(height: size.height15),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        size.borderRadiusSize25,
                      ),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(1, 1),
                          color: Colors.grey[200]!,
                          spreadRadius: 15,
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width50,
                        vertical: size.height25,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Html(
                            data: widget.instInfo[widget.index].getTextC(currentLocal),
                            style: {
                              "p": Style(
                                fontSize: FontSize(size.fontSize22),
                                color: Colors.black,
                              ),
                              "strong": Style(fontWeight: FontWeight.bold),
                              "li": Style(fontSize: FontSize(size.fontSize20)),
                            },
                          ),

                          // Содержимое всех шагов
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              instruction
                                  .instructionContentDtos
                                  .length, // количество шагов
                              (i) {
                                final content =
                                    instruction.instructionContentDtos[i];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: size.height15),
                                    Container(
                                      key: _sectionKeys[i], // ключ для шага i
                                      child: text_with_divider(
                                        text: content.getTextSub(currentLocal),
                                        textColor: textDarkBlueColor,
                                        dividerColor: textDarkBlueColor,
                                        fontW: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: size.height10),
                                    Html(
                                      data: content.getTextCon(currentLocal),
                                      style: {
                                        "p": Style(
                                          fontSize: FontSize(size.fontSize22),
                                          color: Colors.black,
                                        ),
                                        "strong": Style(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        "li": Style(
                                          fontSize: FontSize(size.fontSize20),
                                        ),
                                        "a": Style(
                                          textDecoration: TextDecoration.none,
                                          color: Colors.blue,
                                        ),
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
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
