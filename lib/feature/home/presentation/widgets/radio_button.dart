import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/shagi_polucheniye_uslugi_model.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';

class RadioButton extends ConsumerStatefulWidget {
  final AdaptiveSize size;
  final List<ChoiceOption> options;
  final ChoiceOption? choice;
  final ValueChanged<Object?>? onChanged;
  final String? Function(ChoiceOption?)? validator;
  const RadioButton({
    super.key,
    required this.size,
    required this.options,
    required this.choice,
    required this.onChanged,
    this.validator,
  });

  @override
  ConsumerState<RadioButton> createState() => _RadioButtonState();
}

class _RadioButtonState extends ConsumerState<RadioButton> {
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    final currentLocal = ref.watch(localeProvider);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: widget.size.height15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(
                    widget.size.borderRadiusSize25,
                  ),
                ),
                child: Column(
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: widget.size.width20,
                            vertical: widget.size.height8,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    widget.options[index].name.ru!,
                                    style: TextStyle(
                                      fontSize: widget.size.fontSize20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Radio.adaptive(
                                    activeColor: primaryColor,
                                    // hoverColor: Colors.black,
                                    value:
                                        widget.options[index], // текущая опция
                                    groupValue:
                                        widget.choice, // выбранная опция
                                    onChanged: widget.onChanged,
                                    // (ChoiceOption? val) {
                                    //   if (val != null) {
                                    //     setState(() {
                                    //       widget.onChanged?.call(
                                    //         val,
                                    //       ); // уведомляем родителя
                                    //     });
                                    //   }
                                    // },
                                  ),
                                ],
                              ),

                              index < widget.options.length - 1
                                  ? Divider()
                                  : SizedBox.shrink(),
                            ],
                          ),
                        );
                      },
                      separatorBuilder:
                          (context, index) =>
                              SizedBox(height: widget.size.height15),
                      itemCount: widget.options.length,
                    ),
                  ],
                ),
              ),

              // if (field.hasError)
              //   Padding(
              //     padding: EdgeInsets.only(left: 15),
              //     child: Text(
              //       field.errorText!,
              //       style: TextStyle(color: Colors.redAccent),
              //     ),
              //   ),
            ],
          ),
        ),
      ],
    );
  }
}
