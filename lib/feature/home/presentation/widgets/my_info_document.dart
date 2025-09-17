import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class my_info_document extends StatelessWidget {
  final String upText;
  final String downText;
  final double? width;
  final double? height;
  final double? size;
  final double? textwidth;
  const my_info_document({
    super.key,
    required this.upText,
    required this.downText,
     this.width,
     this.height,
     this.size,
     this.textwidth
  });

  @override
  Widget build(BuildContext context) {
    final size1=AdaptiveSize(context);
    return Container(
      width:width ?? double.infinity,
      height:height ?? 120,
      decoration: BoxDecoration(
        border: Border.all(color: primaryColor, width: 1.5),
        // color: Colors.blue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              upText,
              style: TextStyle(fontSize: size ?? 20, color: Colors.grey[700]),
            ),
            SizedBox(height: 10),
            SizedBox(
              width:textwidth ?? size1.screenWidth*0.20,
              child: Text(
                downText,
                maxLines: 2,
                style: TextStyle(
                  fontSize: size ?? 20,
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
