import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/custom_text_field.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:finance_app/features/auth/widget/back_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CreateNewPassword extends StatelessWidget {
  CreateNewPassword({super.key});
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12),
                BackButtonWidget(),
                SizedBox(height: 28),
                Text(
                  "Create new password",
                  style: AppStyles.primaryHeadLinesStyle,
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: 331.w,
                  height: 48.h,
                  child: Text(
                    "Your new password must be unique from those previously used.",
                    style: AppStyles.grey12MediumStyle.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                SizedBox(height: 32),
                CustomTextField(
                  controller: confirmPasswordController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please enter your password";
                    } if(value.length<8){
                      return "Password must be at least 8 characters";
                    }
                      return null;

                  },
                  hintText: "New password",
                ),
                SizedBox(height: 16),
                CustomTextField(
                  controller: passwordController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please confirm your password";
                    } if(value.length<8){
                      return "Password must be at least 8 characters";
                    }
                      return null;

                  },
                  hintText: "confirm password",
                ),
                SizedBox(height: 38),
                PrimaryButtonWidget(
                  buttonText: "Reset Password",
                  onPressed: () {
                    GoRouter.of(context).pushNamed(AppRoutes.passwordChanged);
                    if (formKey.currentState!.validate()) {}
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
