  import 'package:flutter/material.dart';

  class CustomText extends StatelessWidget {
    final String text;
    final double fontSize;
    final FontWeight? fontWeight;
    final Color color;
    final String? fontFamily;
    final TextAlign? textAlign;
    final TextOverflow? overflow;
    final int? maxLines;

    const CustomText({
      super.key,
      required this.text,
      required this.fontSize ,
      this.fontWeight,
      this.fontFamily,
      required this.color,
      this.textAlign,
      required this.overflow,
      required this.maxLines,
    });

    @override
    Widget build(BuildContext context) {
      return Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontFamily: fontFamily,
          color: color,
        ),
      );
    }
  }

  //child: Image.asset("assets/images/logo.png",height: 100, width: 100, fit: BoxFit.contain,),
