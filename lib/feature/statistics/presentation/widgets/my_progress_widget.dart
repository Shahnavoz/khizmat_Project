import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class MyProgressWidget extends StatelessWidget {
  final int requests;
  final double progress; // 2%

  MyProgressWidget({required this.requests, required this.progress});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final screenWidth = media.width;
    final screenHeight = media.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Верхняя строка: текст слева и справа
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Заявок: $requests',
              style: TextStyle(
                fontSize: screenWidth * 0.028,
                color: bottomBarColor,
              ),
            ),
            Text(
              '${(progress * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: screenWidth * 0.022,
              ),
            ),
          ],
        ),

        SizedBox(height: screenHeight * 0.022),
        // Прогресс-бар
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
            minHeight: 5,
          ),
        ),
      ],
    );
  }
}
