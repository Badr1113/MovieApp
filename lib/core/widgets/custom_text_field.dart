import 'package:flutter/material.dart';

import '../resources/color_manager.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? prefixIcon;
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
      textInputAction: isSearch ? TextInputAction.search : null,
      cursorColor: ColorManager.white,
      onChanged: onChanged,
      controller: textEditingController ?? controller,
      obscureText: isPassword,
      style: const TextStyle(color: ColorManager.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: ColorManager.grey),
        prefixIcon: prefixIcon,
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
