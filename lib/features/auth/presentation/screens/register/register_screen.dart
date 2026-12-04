import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/di/di.dart';
import 'package:movie/core/resources/assets_manager.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/core/resources/font_manager.dart';
import 'package:movie/core/resources/values_manager.dart';
import 'package:movie/core/routes_manager/routes.dart';
import 'package:movie/core/utils/dialog_utils.dart';
import 'package:movie/core/widgets/custom_button.dart';
import 'package:movie/core/widgets/custom_text_button.dart';
import 'package:movie/core/widgets/custom_text_field.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
import 'package:movie/features/auth/presentation/view_model/auth_view_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var viewModel=getIt<AuthViewModel>();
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
    return BlocProvider.value(
      value: viewModel,
      child: Scaffold(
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
              BlocListener<AuthViewModel,AuthState>(
                listener: (BuildContext context, AuthState state) {
                  if (state is AuthLoading) {
                    DialogUtils.showLoading(context, dismissible: false);
                  } else if (state is AuthError) {
                    DialogUtils.hideDialog(context);
                    DialogUtils.showToast(state.failure.message, Colors.red);
                  } else if (state is AuthSuccess) {
                    DialogUtils.hideDialog(context);
                    DialogUtils.showToast("Register Successfully", Colors.green);
                    Navigator.pushReplacementNamed(context, Routes.loginRoute);
                  }
                },
                child: CustomButton(
                  text: "Create Account",
                  fontWeight: FontWeightManager.regular,
                  onPressed: () {
                    if(passwordController.text!=confirmPasswordController.text){
                      DialogUtils.showToast("Passwords don't match", Colors.red);
                      return;
                    }
                    viewModel.register(RegisterParameter(name: nameController.text.trim(), email: emailController.text.trim(), password: passwordController.text, phone: phoneController.text));
                  },
                ),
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
      ),
    );
  }
}
/// when i register it show dialog and didnt dissaper rember it to fix it soon
/// need to add valataion
/// need to add google sign in
/// need to save user after login so when open app again dont need to login everytime
/// need to show password when click on icon visabltiy
