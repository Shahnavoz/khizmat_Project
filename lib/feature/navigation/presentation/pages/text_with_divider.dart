import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class text_with_divider extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Color? dividerColor;
  final FontWeight? fontW;
  text_with_divider({
    super.key,
    required this.text,
    this.textColor,
    this.dividerColor,
    this.fontW
  });

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: size.fontSize25,
            color: textColor ?? bottomBarColor,
            fontWeight: fontW ?? FontWeight.normal
          ),
        ),
        SizedBox(height: size.height10),
        Divider(color: dividerColor ?? Colors.grey),
        SizedBox(height: size.height20),
      ],
    );
  }
}
