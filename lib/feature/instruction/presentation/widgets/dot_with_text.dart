import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';

class dot_with_text extends StatelessWidget {
  final String title;
  final Color? color;
  final IconData? icon;
  const dot_with_text({
    super.key,
    required this.size,
    required this.title,
    this.color,
    this.icon,
  });

  final AdaptiveSize size;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon == null
            ? Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color ?? Colors.white,
                shape: BoxShape.circle,
              ),
            )
            : Icon(icon, size: size.iconSize40, color: Colors.grey[400]),
        SizedBox(width: size.width25),
        SizedBox(
          width: size.screenWidth * 0.6,
          child: Text(
            title,
            maxLines: 3,
            style: TextStyle(
              fontSize: size.fontSize20,
              fontWeight: FontWeight.w500,
              color: Colors.grey[300],
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
