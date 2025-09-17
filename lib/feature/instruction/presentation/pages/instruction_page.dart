import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/instruction/data/providers/instruction_provider.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/pages/instruction_detail_page.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/widgets/instruction_container.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class InstructionPage extends ConsumerStatefulWidget {
  const InstructionPage({super.key});

  @override
  ConsumerState<InstructionPage> createState() => _InstructionPageState();
}

class _InstructionPageState extends ConsumerState<InstructionPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final asyncInst = ref.watch(instructionProvider);
    final currentLocal = ref.watch(localeProvider);
    return Scaffold(
      body: Column(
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
                  slesh1: '/',
                  slesh2: '',
                  slesh3: '',
                  color1: Colors.grey[600],
                  color: primaryColor,
                  text4: S.of(context).instruction,
                ),

                SizedBox(height: size.height20),
                bolshoy_zagolovok(title: S().instruction),
                SizedBox(height: size.height20),
                asyncInst.when(
                  data: (value) {
                    final instInfo = value!.data;
                    instInfo.sort((a, b) => a.id.compareTo(b.id));
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            instruction_container(
                              size: size,
                              title: instInfo[index].getTextT(currentLocal!),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => InstructionDetailPage(
                                          instInfo: instInfo,
                                          index: index,
                                        ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: size.height18),
                            // instruction_container(
                            //   size: size,
                            //   title:
                            //       'Личный кабинет физических и юридических лиц',
                            //   onTap: () {},
                            // ),
                          ],
                        );
                      },
                      separatorBuilder:
                          (context, index) => SizedBox(height: size.height15),
                      itemCount: instInfo.length,
                    );
                  },
                  error:
                      (error, stackTrace) =>
                          Center(child: Text('Error: $error')),
                  loading: () => Center(child: CircularProgressIndicator()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
