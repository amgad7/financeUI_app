import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/custom_text_field.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:finance_app/features/auth/widget/back_button_widget.dart';
import 'package:finance_app/features/auth/widget/custom_or_login_widget.dart';
import 'package:finance_app/features/auth/widget/social_ligin_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegesterScreen extends StatefulWidget {
  const RegesterScreen({super.key});

  @override
  State<RegesterScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegesterScreen> {
  bool isPassword = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController userNameController =TextEditingController();
  TextEditingController confirmPasswordController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12),
                  BackButtonWidget(),
                  SizedBox(height: 28),
                  SizedBox(
                    width: 331.w,
                    height: 78.h,
                    child: Text(
                      "Hello! Register to get started",
                      style: AppStyles.primaryHeadLinesStyle,
                    ),
                  ),
                  SizedBox(height: 32),
                  CustomTextField(
                      controller: userNameController,
                      validator: (value) {
                        if(value!.isEmpty){
                          return "Please enter your name";
                        }
                        return null;
                      },
                      hintText: "UserName", width: 331.w),
                  SizedBox(height: 15),
                  CustomTextField(
                      controller: emailController,
                      validator: (value) {
                        if(value!.isEmpty){
                          return "Please enter your email";
                        }
                        return null;
                      },
                      hintText: "Email", width: 331.w),
                  SizedBox(height: 15),
                  CustomTextField(
                      controller: passwordController,
                      validator: (value) {
                        if(value!.isEmpty){
                          return "Please enter your password";
                        }
                        if(value.length < 6){
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                      hintText: "Password", width: 331.w),
                  SizedBox(height: 15),
                  CustomTextField(
                      controller: confirmPasswordController,
                      validator: (value) {
                        if(value!.isEmpty){
                          return "Please confirm your password";
                        }
                        if(value.length < 6){
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                      hintText: "Confirm Password", width: 331.w),
                  SizedBox(height: 30),
                  PrimaryButtonWidget(
                    onPressed: () {
                      if(formKey.currentState!.validate()){

                      }
                    },
                    buttonText: "Login",
                    width: 331.w,
                    height: 56.h,
                  ),
                  SizedBox(height: 35),
                  CustomOrLoginWidget(),
                  SizedBox(height: 22),
                  SocialLiginIcon(),
                  SizedBox(height: 40),
                  Center(
                    child: InkWell(
                      onTap: () {
                        context.pushNamed(AppRoutes.login);
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Welcome back! Again!",
                          style: AppStyles.black15BoldStyle.copyWith(
                            color: AppColors.primaryColor,
                          ),
                          children: [
                            TextSpan(
                              text: "Login Now",
                              style: AppStyles.black15BoldStyle,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
