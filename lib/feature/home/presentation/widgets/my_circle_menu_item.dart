import 'package:flutter/material.dart';

class my_circle_menu_item extends StatelessWidget {
  final void Function()? onTap;
  final IconData icon;
  final double? width;
  final double? height;
  my_circle_menu_item({
    super.key,
    required this.onTap,
    required this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    // final size = AdaptiveSize(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 35,
        height: height ?? 35,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, size: 20, color: Colors.white),
        ),
      ),
    );
  }
}
