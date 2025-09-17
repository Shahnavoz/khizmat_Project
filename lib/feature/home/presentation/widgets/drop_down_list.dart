import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class DetailInfoTile extends StatelessWidget {
  final String dropDTitle;
  final List<Widget> children;
  final double? fontsize;
  const DetailInfoTile({
    super.key,
    required this.dropDTitle,
    required this.children,
    this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Container(
      decoration: BoxDecoration(
        // border: Border.all()
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width20,
          vertical: size.height8,
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent, // отключаем Divider
          ),
          child: ExpansionTile(
            // backgroundColor: Colors.transparent,
            iconColor: primaryColor,
            collapsedIconColor: primaryColor,
            tilePadding: EdgeInsets.zero,
            title: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                dropDTitle,
                style: TextStyle(
                  fontSize: fontsize ?? 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            children: children,
          ),
        ),
      ),
    );
  }
}
