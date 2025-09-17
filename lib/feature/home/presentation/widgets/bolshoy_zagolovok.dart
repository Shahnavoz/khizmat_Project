import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class bolshoy_zagolovok extends StatelessWidget {
  final String title;
  final double? fontSize;
  final Divider? divider;
  final Color? color;
  const bolshoy_zagolovok({
    super.key,
    required this.title,
    this.fontSize,
    this.divider,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return SizedBox(
      width: size.screenWidth * 0.9,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 3,
            style: TextStyle(
              fontSize: fontSize ?? size.fontSize34,
              fontWeight: FontWeight.bold,
              color: color ?? textDarkBlueColor,
            ),
          ),
          SizedBox(height: 5),
          divider ?? SizedBox.shrink(),
        ],
      ),
    );
  }
}
