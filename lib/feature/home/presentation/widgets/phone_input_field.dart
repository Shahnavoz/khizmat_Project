import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class PhoneInputField extends StatefulWidget {
  final String textSpanText;
  const PhoneInputField({super.key, required this.textSpanText});

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  final phoneFormatter = MaskTextInputFormatter(
    mask: '+992', // Шаблон Таджикистана
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '* ',
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
              TextSpan(
                text: widget.textSpanText,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 13),
        TextFormField(
          keyboardType: TextInputType.phone,
          inputFormatters: [phoneFormatter],
          decoration: InputDecoration(
            hintText: '+992 __ ___ __ __',
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: primaryColor),
            ),
          ),
        ),
      ],
    );
  }
}
