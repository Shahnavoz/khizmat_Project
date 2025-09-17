import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/models/full_application_info_model.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';

class StepWidget extends ConsumerWidget {
  final EachStep step; // ваша модель шага

  const StepWidget({super.key, required this.step});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final currentLocal=ref.watch(localeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   "Шаг ${step.position}: ${step.title.ru}",
        //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        // ),
        SizedBox(height: 10),

        // Группы
        ...step.groups.map((group) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...group.fields.map((field) {
                return Column(
                  children: [
                    _buildRow(
                      field.title.getText(currentLocal),
                      field.type == TypeEnum.DROP_DOWN
                          ? field.option!.getText(currentLocal)
                          : field.value ?? "",
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: DottedLine(
                        lineThickness: 1,
                        dashColor: primaryColor,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ],
          );
        }).toList(),

        SizedBox(height: 20), // отступ между шагами
      ],
    );
  }

  Widget _buildRow(String title, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Text(
                  title,
                  maxLines: 3,
                  style: TextStyle(
                    fontSize: 19,
                    color: Colors.grey[600]!,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              SizedBox(
                child: Text(
                  value,
                  maxLines: 3,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: color,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          SizedBox(),
        ],
      ),
    );
  }
}
