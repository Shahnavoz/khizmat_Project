import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class instruction_container extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  const instruction_container({
    super.key,
    required this.size,
    required this.title,
    required this.onTap
  });

  final AdaptiveSize size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size.borderRadiusSize15),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              offset: Offset(1, 1),
              color: Colors.grey[300]!,
              spreadRadius: 5,
              blurRadius: 15,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width25,
            vertical: size.height25,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: size.screenWidth*0.65,
                child: Text(
                  title,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: size.fontSize20,
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: primaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
