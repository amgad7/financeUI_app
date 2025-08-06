import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomVisaItem extends StatelessWidget {
  final String? visaName;
  final String? visaNumber;
  final String? date;
  final String? visaMoney;
  final String image;
  final Color color;

  const CustomVisaItem({
    super.key,
    this.visaName,
    this.visaNumber,
    this.date,
    this.visaMoney,
    required this.image, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 327.w,
          height: 179.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          width: 250.w,
          height: 150.h,
          child: Image.asset("assets/images/layer2.png"),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          width: 130.w,
          height: 111.h,
          child: Image.asset("assets/images/layer1.png"),
        ),
        Positioned(top: 26, right: 29, child: Image.asset(image)),
        Positioned(
          top: 24,
          left: 24,
          child: Text(visaName!, style: AppStyles.white12BoldStyle),
        ),
        SizedBox(height: 18.h),
        Positioned(
          top: 62,
          left: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Balance",
                style: AppStyles.grey12MediumStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "$visaMoney EG,",
                style: AppStyles.black16w600Style.copyWith(
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 24,
          bottom: 17,
          child: Text(
            visaNumber!,
            style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
          ),
        ),
        Positioned(
          right: 24,
          bottom: 19,
          child: Text(date!, style: AppStyles.white12BoldStyle),
        ),
      ],
    );
  }
}
