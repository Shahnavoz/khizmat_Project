import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';

class MyTextField extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double? borderRadius;
  final Color? borderColor;
  final Function(String)? onChanged;

  const MyTextField({
    super.key,
    this.labelText,
    this.hintText,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.borderRadius,
    this.borderColor,
    this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    final size=AdaptiveSize(context);
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: size.height10, vertical: size.height8),
      child: TextFormField(
        onChanged: onChanged,
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          // prefixIcon: Padding(
          //   padding:  EdgeInsets.only(left: 0),
          //   child: prefixIcon ?? SizedBox.shrink(),
          // ),
          labelText: labelText,
          hintText: hintText,
          hintStyle: TextStyle(fontSize: size.fontSize20, color: Colors.grey),
          labelStyle: TextStyle(color: Colors.black),
          floatingLabelStyle: TextStyle(color: Colors.black),
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? size.borderRadiusSize25),
            borderSide: BorderSide(color: borderColor ?? Colors.grey.shade500),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? size.borderRadiusSize25),
            borderSide: BorderSide(color: primaryColor, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? size.borderRadiusSize25),
            borderSide: BorderSide(color: Colors.red[300]!, width: 2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? size.borderRadiusSize25),
            borderSide: BorderSide(color: Colors.red[300]!, width: 2),
          ),
        ),
      ),
    );
  }
}

