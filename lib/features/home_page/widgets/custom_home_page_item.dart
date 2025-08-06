import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHomePageItem extends StatelessWidget {
  final String? title;
  final String? description;
  final IconData? icon;
  const CustomHomePageItem({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 156.w,
      height: 140.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Color(0xffE3E9ED)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: Color(0xffECF1F6),
              ),
              child: Icon(icon, color: AppColors.primaryColor),
            ),
            SizedBox(height: 12),
            Text(title!, style: AppStyles.black16w600Style),
            SizedBox(height: 4),
            Text(
              description!,
              style: AppStyles.grey12MediumStyle.copyWith(
                color: Color(0xff9CA4AB),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
