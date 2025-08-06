import 'dart:ui';

import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyles {
  static TextStyle primaryHeadLinesStyle = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.primaryColor,
  );
  static TextStyle secondaryHeadLinesStyle = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.secondaryColor,
  );
  static TextStyle black16w600Style = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.blackColor,
  );
  static TextStyle grey12MediumStyle = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.greyColor,
  );
  static TextStyle black15BoldStyle = TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.bold,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.blackColor,
  );
  static TextStyle black18BoldStyle = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.blackColor,
  );
  static TextStyle white12BoldStyle = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.bold,
    fontFamily: AppFonts.mainFontName,
    color: AppColors.whiteColor,
  );
}
