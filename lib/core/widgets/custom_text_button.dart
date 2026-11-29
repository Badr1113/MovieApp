import 'package:flutter/material.dart';
import 'package:movie/core/resources/color_manager.dart';

class CustomTextButton extends StatelessWidget {
  CustomTextButton({
    super.key,
    required this.text,
    required this.onTap,
    this.fontWeight,
    this.fontSize,
    this.color,
  });
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap:onTap,
        child: Text(
            text,
            style:TextStyle(
          fontSize: fontSize??14,
              fontWeight: fontWeight ?? FontWeight.w900,
              color: color??ColorManager.primaryYellow
        )));
  }
}
