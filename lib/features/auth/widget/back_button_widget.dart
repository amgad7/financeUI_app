import 'package:finance_app/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return    Container(
      width: 41.w,
      height: 41.h,
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: Color(0xffE8ECF4)),
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: InkWell(
        onTap: () {
          GoRouter.of(context).pop();
        },
        child: Icon(Icons.arrow_back_ios_new,color: AppColors.primaryColor,),
      ),
    );
  }
}
