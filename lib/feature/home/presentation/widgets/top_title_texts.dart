import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/home_page.dart';

class top_title_texts extends StatelessWidget {
  final String? text1;
  final String? text2;
  final String? text3;
  final String? text4;
  final String? slesh1;
  final String? slesh3;
  final String? slesh2;
  final Color? color;
  final Color? color1;
  final void Function()? onTapT2;
  final void Function()? onTapT3;
  const top_title_texts({
    super.key,
    this.text1,
    this.text2,
    this.text3,
    this.slesh1,
    this.slesh2,
    this.color,
    this.color1,
    this.onTapT2,
    this.onTapT3,
    this.text4,
    this.slesh3
  });

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: Text(
            text1 ?? '',
            style: TextStyle(fontSize: size.fontSize20, color: color),
          ),
        ),
        Text(' ${slesh1} ', style: TextStyle(fontSize: size.fontSize18)),
        GestureDetector(
          onTap: onTapT2,
          child: Text(
            text2 ?? '',
            style: TextStyle(
              fontSize: size.fontSize18,
              color: color,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        Text(' ${slesh2} ', style: TextStyle(fontSize: size.fontSize18)),
        SizedBox(
          child: GestureDetector(
            onTap: onTapT3,
            child: Text(
              overflow: TextOverflow.ellipsis,
              text3 ?? '',
              style: TextStyle(fontSize: size.fontSize18, color:color ?? color1),
            ),
          ),
        ),
        Text(' $slesh3 ', style: TextStyle(fontSize: size.fontSize18)),
        SizedBox(
          width: size.screenWidth * 0.26,
          child: Text(
            overflow: TextOverflow.ellipsis,
            text4 ?? '',
            style: TextStyle(fontSize: size.fontSize18, color: color1),
          ),
        ),
      ],
    );
  }
}
