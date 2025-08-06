import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_styles.dart';
import '../../auth/widget/back_button_widget.dart';

class CustomTopMyCard extends StatelessWidget {
  const CustomTopMyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BackButtonWidget(),
        Text("My Card", style: AppStyles.black18BoldStyle),
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Color(0xffE3E9ED)),
          ),
          child: Icon(
            Icons.more_horiz_outlined,
            size: 24,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
