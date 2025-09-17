import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/widgets/dot_with_text.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class DifferentInstContainer extends StatelessWidget {
  const DifferentInstContainer({
    super.key,
    required this.size,
    required this.onTap,
    required this.selectedStep,
    required this.dotTextColor,
  });

  final AdaptiveSize size;
  final void Function(int index) onTap;
  final int selectedStep;
  final Color? dotTextColor;

  @override
  Widget build(BuildContext context) {
    final titles = [
      S.of(context).VkhodVPersonalCabinet,
      S.of(context).registration,
      S.of(context).downloadApp,
    ];

    return Column(
      children: List.generate(titles.length, (index) {
        return Column(
          children: [
            InkWell(
              onTap: () => onTap(index),
              child: dot_with_text(
                size: size,
                title: titles[index],
                color: dotTextColor,
              ),
            ),
            SizedBox(height: size.height15),
          ],
        );
      }),
    );
  }
}

class DifferentInstContainer1 extends StatelessWidget {
  const DifferentInstContainer1({
    super.key,
    required this.size,
    required this.onTap,
    required this.selectedStep,
    required this.dotTextColor,
    this.elements,
  });

  final AdaptiveSize size;
  final void Function(int index) onTap;
  final int selectedStep;
  final Color dotTextColor;
  final List<Map<String, dynamic>>? elements;

  @override
  Widget build(BuildContext context) {
    final titles = [S.of(context).profilePolzovatelya];
    final data =
        elements ??
        List.generate(
          titles.length,
          (index) => {"text": titles[index], "icon": null},
        );

    return Column(
      children: List.generate(
        data.length,
        (index) {
          return Column(
            children: [
              InkWell(
                onTap: () => onTap(index),
                child: dot_with_text(
                  size: size,
                  title: data[index]['text'],
                  color: dotTextColor,
                  icon: data[index]['icon'],
                ),
              ),
              SizedBox(height: size.height15),
            ],
          );
        },
      ),
    );
  }
}

// class different_inst_container1 extends StatelessWidget {
//   const different_inst_container1({super.key, required this.size});

//   final AdaptiveSize size;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         dot_with_text(size: size, title: 'Профиль пользователя'),
//         SizedBox(height: size.height15),
//       ],
//     );
//   }
// }
