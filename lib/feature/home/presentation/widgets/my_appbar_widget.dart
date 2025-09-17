import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_circle_menu_item.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';

class my_appbar_widget_main extends StatelessWidget {
  final void Function()? onTap;
  my_appbar_widget_main({super.key, required this.media, required this.onTap});

  final Size media;

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Container(
      height: media.height * 0.11,
      decoration: BoxDecoration(color: primaryColor),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width20,
            vertical: size.height20,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                'assets/icons/logo-white_gerb.svg',
                width: media.width * 0.86,
              ),

              my_circle_menu_item(
                width: size.screenWidth * 0.095,
                height: size.screenHeight * 0.95,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NavigationPage()),
                  );
                },
                icon: Icons.menu,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
