import 'package:flutter/material.dart';
import '../resources/color_manager.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final Widget? prefixWidget;
  final Widget? suffixIcon;
  final bool isPassword;
  final bool isSearch;
  final void Function(String controllerText) getController;
  final void Function(String controllerText)? onChanged;
  final TextEditingController? textEditingController;
  final TextEditingController controller = TextEditingController();

  CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.prefixWidget,
    this.suffixIcon,
    this.isPassword = false,
    required this.getController,
    this.isSearch = false,
    this.onChanged,
    this.textEditingController,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.white,
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: ColorManager.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: ColorManager.grey),
        prefixIcon: prefixWidget ??
            (prefixIcon != null ? Icon(prefixIcon, color: ColorManager.white) : null),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: ColorManager.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
