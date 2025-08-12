import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/core/styles/app_images.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/primary_outlined_button.dart';

class OnBordingScreen extends StatelessWidget {
  const OnBordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              fit: BoxFit.cover,
              AppImages.onBord,
              width: 375.w,
              height: 570.h,
            ),
            SizedBox(height: 22.h),
            PrimaryButtonWidget(
              onPressed: () {
                GoRouter.of(context).pushNamed(AppRoutes.mainScreen);
              },
              buttonText: "Login",
              width: 331.w,
              height: 56.h,
            ),
            SizedBox(height: 15.h),
            PrimaryOutlinedButton(
              onPressed: () {
                GoRouter.of(context).pushNamed(AppRoutes.login);
        
              },
              buttonText: "Register",
              width: 331.w,
              height: 56.h,
            ),
            SizedBox(height: 46),
            Text(
              "Continue as a guest",
        
              style: AppStyles.black15BoldStyle.copyWith(
                decoration: TextDecoration.underline,
                color: Color(0xff202955),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
