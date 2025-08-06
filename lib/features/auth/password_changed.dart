import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/Successmark.png",
              width: 100,
              height: 100,
            ),
            SizedBox(height: 35),
            Text(
              "Password Changed!",
              style: AppStyles.black15BoldStyle.copyWith(
                fontSize: 26,
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 232.w,
              height: 82.h,
              child: Text(
                textAlign: TextAlign.center,
                "Your password has been changed successfully.",
                style: AppStyles.grey12MediumStyle.copyWith(fontSize: 15),
              ),
            ),
            SizedBox(height: 40),
            PrimaryButtonWidget(buttonText: "Back to Login", onPressed: () {
              Navigator.pop(context);
            }),
          ],
        ),
      ),
    );
  }
}
