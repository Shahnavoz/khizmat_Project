import 'package:flutter/material.dart';

class circle_container_with_number extends StatelessWidget {
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final String number;
  const circle_container_with_number({
    super.key,
    required this.color,
    required this.number,
    required this.textColor,
    this.borderColor
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? Colors.transparent,width: 2),
        shape: BoxShape.circle,
        color: color,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          number,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
