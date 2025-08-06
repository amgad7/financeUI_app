import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/core/widgets/primary_button_widget.dart';
import 'package:finance_app/features/auth/widget/back_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreen();
}

class _VerifyOtpScreen extends State<VerifyOtpScreen> {
  bool isPassword = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController verifyController = TextEditingController();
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
                    child: Text(
                      "OTP Verification",
                      style: AppStyles.primaryHeadLinesStyle,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Enter the verification code we just sent on your email address.",
                    style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
                  ),
                  SizedBox(height: 32),
                  PinCodeTextField(
                    keyboardType: TextInputType.number,
                    textStyle: AppStyles.primaryHeadLinesStyle.copyWith(
                      fontSize: 22.sp,
                    ),
                    appContext: context,
                    length: 4,
                    controller: verifyController,
                    enableActiveFill: true,
                    pinTheme: PinTheme(
                      fieldWidth: 70.w,
                      fieldHeight: 60.h,
                      shape: PinCodeFieldShape.box,
                      selectedColor: AppColors.primaryColor,
                      activeColor: AppColors.blackColor,
                      inactiveColor: AppColors.greyColor,
                      inactiveFillColor: AppColors.greyColor.withOpacity(0.2),
                      selectedFillColor: AppColors.whiteColor,
                      activeFillColor: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    onChanged: (value) {},
                    onCompleted: (value) {
                      GoRouter.of(context).pushNamed(AppRoutes.onBordingScreen);
                    },
                  ),
                  SizedBox(height: 38),
                  PrimaryButtonWidget(buttonText: "verify", onPressed: () {}),
                  SizedBox(height: 357),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Didn’t received code? ",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: AppColors.primaryColor,
                        ),
                        children: [
                          TextSpan(
                            text: " Resend",
                            style: AppStyles.black15BoldStyle,
                          ),
                        ],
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
