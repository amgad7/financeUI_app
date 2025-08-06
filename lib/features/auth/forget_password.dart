import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/custom_text_field.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:finance_app/features/auth/widget/back_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
                  Text(
                    "Forget Password?",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: 331.w,
                    height: 48.h,
                    child: Text(
                      "Don't worry! It occurs. Please enter the email address linked with your account.",
                      style: AppStyles.grey12MediumStyle.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 32),
                  CustomTextField(
                    controller: emailController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter your email";
                      } else {
                        return null;
                      }
                    },
                    hintText: "Enter your email",
                  ),
                  SizedBox(height: 38),
                  PrimaryButtonWidget(
                    buttonText: "Send Code",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {}
                    },
                  ),
                  SizedBox(height: 361),
                  Center(
                    child: InkWell(
                      onTap: () {
                        GoRouter.of(context).pushNamed(AppRoutes.createNewPassword);
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Remember Password?",
                          style: AppStyles.black15BoldStyle.copyWith(
                            color: AppColors.primaryColor,
                          ),
                          children: [
                            TextSpan(
                              text: " Login",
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
