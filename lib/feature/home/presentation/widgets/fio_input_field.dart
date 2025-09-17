import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class FioInputField extends StatefulWidget {
  final String textSpanText;
  final String hinttext;
  final TextEditingController controller;
  final IconButton? icon;
  final int? maxLength;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Key? formKey;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;
  // final bool isRequired;
  // final bool visible;
  final bool? readOnly;
  // final bool disabled;
  const FioInputField({
    super.key,
    required this.textSpanText,
    required this.hinttext,
    required this.controller,
    this.icon,
    this.maxLength,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.formKey,
    this.onChanged,
    this.onFieldSubmitted,
    // required this.isRequired,
    // required this.visible,
     this.readOnly,
     this.onTap
    // required this.disabled,
  });

  @override
  State<FioInputField> createState() => _FioInputFieldState();
}

class _FioInputFieldState extends State<FioInputField> {
  bool _showError = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Заголовок с красной звёздочкой
        SizedBox(height: 15),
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
        const SizedBox(height: 10),

        // Поле ввода
        Container(
          key: widget.formKey,
          child: GestureDetector(
            onTap: widget.onTap,
            child: TextFormField(
              onFieldSubmitted: widget.onFieldSubmitted,
                    
              // key: widget.formKey,
              validator: widget.validator,
              keyboardType: widget.keyboardType,
              inputFormatters: widget.inputFormatters,
              // inputFormatters: [MaskTextInputFormatter(mask: '_________')],
              readOnly: widget.readOnly ?? false,
              // enabled: widget.disabled,
              // obscureText: widget.visible,
              maxLength: widget.maxLength,
              controller: widget.controller,
                    
              // keyboardType: TextInputType.name,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.grey[400]!, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: primaryColor),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.red),
                ),
                hintText: widget.hinttext,
                hintStyle: TextStyle(fontWeight: FontWeight.bold),
                suffixIcon: widget.icon,
                    
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                errorText: _showError ? 'Поле обязательно для заполнения' : null,
              ),
              onChanged: widget.onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
