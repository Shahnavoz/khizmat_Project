import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/consts/link_helper.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class my_bottom_bar_widget extends StatelessWidget {
  const my_bottom_bar_widget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Container(
      width: double.infinity,
      height: size.height300,
      decoration: BoxDecoration(
        // border: Border.all(),
        color: bottomBarColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone, size: size.iconSize40, color: Colors.white),
                  SizedBox(width: size.width20),
                  GestureDetector(
                    onTap: () {
                      LinkHelper.callPhone('+992 37 221- 02 - 59');
                    },
                    child: Text(
                      '+992 37 221- 02 - 59',
                      style: TextStyle(
                        fontSize: size.fontSize18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.email_outlined,
                    size: size.iconSize40,
                    color: Colors.white,
                  ),
                  SizedBox(width: size.width20),
                  GestureDetector(
                    onTap: () {
                      LinkHelper.sendEmail('info@license.tj');
                    },
                    child: Text(
                      'info@license.tj',
                      style: TextStyle(
                        fontSize: size.fontSize18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: size.height15),

          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 25),
                  Text(
                    S.of(context).nelpAndSupport,
                    style: TextStyle(
                      fontSize: size.fontSize20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: size.width25),
                  Text(
                    S.of(context).ObratnayaSvyaz,
                    style: TextStyle(
                      fontSize: size.fontSize20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height15),
            ],
          ),

          Center(
            child: Text(
              S.of(context).pravo,
              style: TextStyle(
                fontSize: size.fontSize20,
                color: Colors.grey[200],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
