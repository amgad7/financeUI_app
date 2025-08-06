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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPassword = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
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
                    width: 280.w,
                    height: 83.h,
                    child: Text(
                      "Welcome back! Again!",
                      style: AppStyles.primaryHeadLinesStyle,
                    ),
                  ),
                  SizedBox(height: 32),
                  CustomTextField(
                    controller: emailController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter your email";
                      }
                      return null;
                    },
                    hintText: "Enter your email",
                    width: 331.w,
                  ),
                  SizedBox(height: 15),
                  CustomTextField(
                    controller: passwordController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter your password";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      } else {
                        return null;
                      }
                    },
                    hintText: "Enter your password",
                    width: 331.w,
                    suffixIcon: InkWell(
                      onTap: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      child:
                          isPassword
                              ? Icon(Icons.remove_red_eye)
                              : Icon(Icons.remove_red_eye_outlined),
                    ),
                    isPassword: isPassword,
                  ),
                  SizedBox(height: 15),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                        GoRouter.of(context).pushNamed(AppRoutes.forgotPassword);
                      },
                      child: Text(
                        "Forget password?",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: Color(0xff6A707C),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  PrimaryButtonWidget(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        GoRouter.of(context).pushNamed(AppRoutes.verifyOtpScreen);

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
                  SizedBox(height: 155),
                  Center(
                    child: InkWell(
                      onTap: () {
                        GoRouter.of(context).pushNamed(AppRoutes.register);
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Welcome back! Again!",
                          style: AppStyles.black15BoldStyle.copyWith(
                            color: AppColors.primaryColor,
                          ),
                          children: [
                            TextSpan(
                              text: "Register Now",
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
