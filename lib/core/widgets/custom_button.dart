import 'package:flutter/material.dart';
import 'package:movie/core/resources/font_manager.dart';
import '../resources/color_manager.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final FontWeight? fontWeight;
  final double? fontSize;
  final Color? borderSideColor;
  final Widget? prefixIcon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.fontWeight,
    this.fontSize,
    this.borderSideColor,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? ColorManager.primaryYellow,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: borderSideColor ?? Colors.transparent, width: 1.5),
          borderRadius: BorderRadius.circular(15),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (prefixIcon != null) ...[
            prefixIcon!,
            const SizedBox(width: 10),
          ],
          Text(
            text,
            style: TextStyle(
              color: textColor ?? ColorManager.primaryBackground,
              fontSize: fontSize ?? FontSize.s20,
              fontWeight: fontWeight ?? FontWeightManager.semiBold,
            ),
          ),
        ],
      ),
    );
  }
}
