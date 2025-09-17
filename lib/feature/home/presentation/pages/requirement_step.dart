import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
// import 'package:khizmat_e_hukumat/feature/category/data/models/subcateg_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/step_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/poluchit_uslugu_page.dart';

class RequirementStep extends ConsumerStatefulWidget {
  final List<Requirement> stepRequirement;
  const RequirementStep({super.key, required this.stepRequirement});

  @override
  ConsumerState<RequirementStep> createState() => _RequirementStepState();
}

class _RequirementStepState extends ConsumerState<RequirementStep> {
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Scaffold(
      body: Column(
        children: [
          ...widget.stepRequirement.map((stepR) {
            final checkBox = ref.watch(checkBoxProvider);
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      size.borderRadiusSize25,
                    ),
                    color: Color(0xFFfff4dc),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width20,
                      vertical: size.height18,
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Напоминаем Вам, что в результате подачи этого заявления, если вам предоставлены лицензия и разрешение, или если вы получили уведомление о начале деятельности, напоминаем,что в процессе своей деятельности вы должны неукоснительно соблюдать следующие требования и условия, в случае несоблюдения этих требований вы можете быть привлечены к ответственности в соответствии с действующим законодательством:',
                          style: TextStyle(
                            fontSize: size.fontSize18,
                            height: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: size.height15),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      size.borderRadiusSize25,
                    ),
                    color: Color(0xFFf7f7f7),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width20,
                      vertical: size.height18,
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          activeColor: primaryColor,
                          value: checkBox,
                          onChanged: (newValue) {
                            ref.read(checkBoxProvider.notifier).state =
                                newValue!;
                          },
                        ),
                        SizedBox(
                          width: size.screenWidth * 0.75,
                          child: Html(
                            data: stepR.content.ru,
                            style: {
                              "p": Style(
                                fontSize: FontSize(size.fontSize22),
                                color: Colors.black,
                              ),
                              "strong": Style(fontWeight: FontWeight.bold),
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: size.height20),
              ],
            );
          }),
        ],
      ),
    );
  }
}
