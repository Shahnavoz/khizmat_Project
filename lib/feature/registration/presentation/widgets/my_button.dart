import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class MyButton extends StatelessWidget {
  final String text;
  final Function()? onPressed;
  final double size;
  final Widget? icon;
  final Color? backColor;
  final Color? textColor;
  final Color? borderColor;
  MyButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.size,
    this.icon,
    this.backColor,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size1 = AdaptiveSize(context);

    return Container(
      width: media.width * size,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backColor ?? primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical: size1.height10),

          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  text,
                  style: TextStyle(
                    fontSize: size1.fontSize14,
                    color: textColor ?? Colors.white,
                  ),
                ),
                SizedBox(width: 10),
                icon ?? SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
