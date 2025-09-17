import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/circle_container_with_number.dart';

class container_with_line extends StatelessWidget {
  final String? title;
  final String? number;
  final Color? contColor;
  final Color? borderColor;
  final Color? textColor;
  final line_for_container? line;
  final line_for_container? line1;
  final FontWeight? fontWeight;
  const container_with_line({
    super.key,
    required this.size,
    this.contColor,
    this.number,
    this.borderColor,
    this.textColor,
    this.title,
    this.line,
    this.line1,
    this.fontWeight,
  });

  final AdaptiveSize size;

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Column(
      children: [
        SizedBox(
          width: size.screenWidth * 0.21,
          child: Text(
            maxLines: 3,
            textAlign: TextAlign.center,
            title ?? '',
            style: TextStyle(fontSize: size.fontSize16, fontWeight: fontWeight),
          ),
        ),
        SizedBox(height: size.height15),
        Row(
          children: [
            line ?? SizedBox.shrink(),
            circle_container_with_number(
              number: number ?? '',
              color: contColor ?? Colors.grey[100]!,
              textColor: textColor ?? Colors.grey[600]!,
              borderColor: borderColor,
            ),
            line1 ?? SizedBox.shrink(),
          ],
        ),
      ],
    );
  }
}

class line_for_container extends StatelessWidget {
  final double width;
  final Color? lineColor;
  const line_for_container({super.key, required this.width, this.lineColor});

  @override
  Widget build(BuildContext context) {
    return Container(width: width, height: 2, color: lineColor ?? Colors.grey);
  }
}
