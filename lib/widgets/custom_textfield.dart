import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final Color? bgColor;
  final String? labelText;
  final String hintText;
  final IconData? prefixIcon;
  final Color? hintTextColor;
  final Widget? suffixIcon;
  final double borderRadius;
  final Color? color;
  final TextInputType? keyboardType;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.controller,
    this.bgColor,
    this.labelText,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.hintTextColor,
    required this.borderRadius,
    required this.keyboardType,
    this.color,
    this.isPassword = false, // 👈 default false
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: keyboardType,
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: bgColor,
        labelText: labelText,
        hintText: hintText,
        hintStyle: TextStyle(color: hintTextColor),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12.0, // Reduce this value to make it shorter
          horizontal: 16.0,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: color ?? Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: color ?? Colors.transparent), // default
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: color ?? Colors.transparent,
          ), // when focused
        ),
      ),
    );
  }
}
