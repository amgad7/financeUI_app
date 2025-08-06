import 'package:finance_app/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final Color? borderColor;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final double? width;
  final bool? isPassword;
  const CustomTextField({
    super.key,
    this.hintText,
    this.borderColor,
    this.suffixIcon,
    this.width,
    this.isPassword, this.controller, this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      child: TextFormField(
        controller: controller,
        validator:validator,
        obscureText: isPassword ?? false,
        cursorColor: AppColors.primaryColor,
        style: TextStyle(
          color: AppColors.blackColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),

            borderSide: BorderSide(
              width: 1,
              color: borderColor ?? AppColors.primaryColor,
            ),
          ),
          hintText: hintText ?? "",
          contentPadding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 18),
          filled: true,
          fillColor: Color(0xffF7F8F9),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
