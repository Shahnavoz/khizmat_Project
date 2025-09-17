import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_button_not_positioned.dart';

class close_icon_positioned extends StatelessWidget {
  const close_icon_positioned({
    super.key,
    required this.context,
  });

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -10,
      right: -10,
      child: close_button_not_positioned(),
    );
  }
}
