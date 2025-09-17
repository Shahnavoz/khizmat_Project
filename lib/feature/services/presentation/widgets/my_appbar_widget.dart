import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';

class my_appbar_widget extends StatelessWidget {
  const my_appbar_widget({super.key, required this.media});

  final Size media;

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Container(
      height: media.height * 0.12,
      decoration: BoxDecoration(color: primaryColor),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                'assets/icons/logo-white_gerb.svg',
                width: media.width * 0.7,
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NavigationPage()),
                  );
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.menu,
                    size: size.iconSize40,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
