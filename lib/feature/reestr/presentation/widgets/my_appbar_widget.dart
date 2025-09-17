import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';


class my_appbar_widget extends StatelessWidget {
  const my_appbar_widget({
    super.key,
    required this.media,
  });

  final Size media;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: media.height * 0.11,
      decoration: BoxDecoration(color: primaryColor),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 20,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                'assets/icons/logo-white_gerb.svg',
                width: media.width * 0.7,
              ),
    
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 2),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Icon(Icons.menu, size: 45, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
