import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/app_colors.dart';

class PrimaryOutlinedButton extends StatelessWidget {
  final String? buttonText;
  final Color? borderColor;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final double? fontSize;
  final void Function()? onPressed;
  const PrimaryOutlinedButton({
    super.key,
    this.buttonText,
    this.borderColor,
    this.textColor,
    this.height,
    this.width,
    this.borderRadius,
    this.onPressed,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        side: BorderSide(
          color: borderColor ?? AppColors.primaryColor,
          width: 1,
        ),
        //backgroundColor: buttonColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        ),
        fixedSize: Size(width ?? 331.w, height ?? 56.h),
      ),
      child: Text(
        buttonText ?? "",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: textColor ?? AppColors.primaryColor,
          fontSize: fontSize ?? 16.sp,
        ),
      ),
    );
  }
}
