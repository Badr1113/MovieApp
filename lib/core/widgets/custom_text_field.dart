import 'package:flutter/material.dart';

import '../resources/color_manager.dart';

/// FROM Mohamed Fawzy You can Change it as you need or remove it

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final bool isSearch;
  void Function(String controllerText) getController;
  TextEditingController controller = TextEditingController();

  CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    required this.getController,
    this.isSearch = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      textInputAction: isSearch == true ? TextInputAction.done : null,
      cursorColor: ColorManager.white,
      onSubmitted: getController,
      controller: controller,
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
