import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class close_button_not_positioned extends StatelessWidget {
  const close_button_not_positioned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.close, color: Colors.white, size: 25),
        ),
      ),
    );
  }
}
