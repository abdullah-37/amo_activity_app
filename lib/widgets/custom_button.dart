import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double buttonTextSize;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final double borderRadius;
  final String? fontFamily;
  final double? width;
  final double? height;
  final FontWeight? fontWeight;
  final VoidCallback onPressed;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.buttonTextSize,
    required this.backgroundColor,
    this.fontFamily,
    required this.textColor,
    required this.borderColor,
    required this.borderRadius,
    required this.onPressed,
    this.fontWeight,
    this.isLoading = false,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: borderColor, width: 2),
          ),
          padding: (height != null || width != null)
              ? const EdgeInsets.symmetric(vertical: 20, horizontal: 20,) // default vertical padding
              : EdgeInsets.zero,//
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            color: textColor,
            strokeWidth: 2,
          ),
        )
            : Text(
          text,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: buttonTextSize,
            fontWeight: fontWeight,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
