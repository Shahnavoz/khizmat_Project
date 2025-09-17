import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class MyButton1 extends StatelessWidget {
  final String text;
 final void Function()? onPressed;
  const MyButton1({super.key, required this.text,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    return Container(
      width: media.width / 1.3,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(size.borderRadiusSize15),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: size.height18),
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: size.fontSize20),
          ),
        ),
      ),
    );
  }
}
