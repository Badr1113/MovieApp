import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/assets_manager.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/core/resources/font_manager.dart';
import 'package:movie/core/resources/values_manager.dart';
import 'package:movie/core/routes_manager/routes.dart';
import 'package:movie/core/widgets/custom_button.dart';
import 'package:movie/core/widgets/custom_text_button.dart';
import 'package:movie/core/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController phoneController;

  @override
  void initState() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    phoneController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.primaryBackground,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back, color: ColorManager.primaryYellow),
          onPressed: () => Navigator.pushReplacementNamed(context,Routes.loginRoute),
        ),
        centerTitle: true,
        title: Text(
          "Register",
          style: TextStyle(
            color: ColorManager.primaryYellow,
            fontSize: 16,
            fontWeight: FontWeightManager.regular,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Center(
              child: Image.asset(
                ImageAssets.registerLogo,
                height: 140.h,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "Avatar",
              style: TextStyle(
                color: ColorManager.white,
                fontSize: 16,
                fontWeight: FontWeightManager.regular,
              ),
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              hintText: "Name",
              controller: nameController,
              prefixWidget: Image.asset(IconAssets.nameIcon),
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              hintText: "Email",
              controller: emailController,
              prefixIcon: Icons.email,
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              hintText: "Password",
              controller: passwordController,
              prefixIcon: Icons.lock,
              isPassword: true,
              suffixIcon:  Icon(
                Icons.visibility_off,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              hintText: "Confirm Password",
              controller: confirmPasswordController,
              prefixIcon: Icons.lock,
              isPassword: true,
              suffixIcon: Icon(
                Icons.visibility_off,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              hintText: "Phone Number",
              controller: phoneController,
              prefixIcon: Icons.phone,
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: "Create Account",
              fontWeight: FontWeightManager.regular,
              onPressed: () {},
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already Have Account ? ",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorManager.white,
                  ),
                ),
                CustomTextButton(
                  text: "Login",
                  onTap: () {
                    Navigator.pushReplacementNamed(context,Routes.loginRoute);
                  },
                ),
              ],
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
