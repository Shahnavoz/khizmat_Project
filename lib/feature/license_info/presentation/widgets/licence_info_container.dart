import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class licence_info_container extends StatelessWidget {
  IconData icon;
  String personLevel;
  String personName;
  Color? backgroundColor;
   licence_info_container({
    super.key,
    required this.size,
    required this.icon,
    required this.personLevel,
    required this.personName,
    this.backgroundColor
  });

  final AdaptiveSize size;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: primaryColor),
        borderRadius: BorderRadius.circular(20),
        color:backgroundColor ?? Colors.white,
        
        ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width25,
          vertical: size.height20,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: size.iconSize80,
              color: primaryColor,
            ),
            SizedBox(width: size.width25),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  personLevel,
                  style: TextStyle(
                    fontSize: size.fontSize20,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: size.height10,),
                SizedBox(
                  width: size.screenWidth*0.65,
                  child: Text(
                    personName,
                    maxLines: 2,
                    style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontSize: size.fontSize18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
