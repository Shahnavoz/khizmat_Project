import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class bold_text_with_primary_color extends StatelessWidget {
  final String text;
  const bold_text_with_primary_color({
    super.key,
    required this.size,
    required this.text
  });

  final AdaptiveSize size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(top: size.height15),
      child: Text(
        text,
        style: TextStyle(
          fontSize: size.fontSize20,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
      ),
    );
  }
}
