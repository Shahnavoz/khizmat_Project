import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/pages/statistic_page.dart';

class statistic_container extends StatelessWidget {
  const statistic_container({
    super.key,
    required this.itemColor,
    required this.screenWidth,
    required this.screenHeight,
    required this.index,
    required this.items,
    this.itemCountList,
  });

  final List<Color> itemColor;
  final List<Map<String, dynamic>> items;
  final double screenWidth;
  final double screenHeight;
  final int index;
  final List<int>? itemCountList;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // border: Border.all(),
        borderRadius: BorderRadius.circular(20),
        color: itemColor[index],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  items[index]['info'],
                  style: TextStyle(
                    fontSize: screenWidth * 0.042,
                    color: Colors.white,
                  ),
                ),
                Icon(
                  items[index]['icon'],
                  size: screenWidth * 0.055,
                  color: Colors.white,
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.042),

            Text(
              itemCountList![index].toString() ?? items[index]['count'],
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
