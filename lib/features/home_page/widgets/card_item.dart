import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_images.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardItem extends StatelessWidget {
  final String? cardName;
  final String? cardDate;
  final String? cardMoney;
  final String? cardNumber;
  const CardItem({
    super.key,
    required this.cardName,
    required this.cardDate,
    required this.cardMoney,
    required this.cardNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 207.w,
          height: 263.h,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: Image.asset(
            AppImages.layer2,
            width: 207.w,
            height: 200.h,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: Image.asset(
            AppImages.layer1,
            width: 100.w,
            height: 130.h,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          top: 24,
          left: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cardName!,
                style: AppStyles.black15BoldStyle.copyWith(
                  color: AppColors.whiteColor,
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 57),
              Text(
                "Balance",
                style: AppStyles.grey12MediumStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "$cardMoney EG",
                style: AppStyles.black16w600Style.copyWith(
                  fontSize: 24,
                  color: AppColors.whiteColor,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 26.h,
          right: 24.w,
          child: Text(
            cardDate!,
            style: AppStyles.grey12MediumStyle.copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          bottom: 24.h,
          left: 24.w,
          child: Text(
            cardNumber!,
            style: AppStyles.black16w600Style.copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
