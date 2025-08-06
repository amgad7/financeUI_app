import 'package:flutter/material.dart';

import '../../core/styles/app_colors.dart';
import '../../core/styles/app_styles.dart';

class CustomMyCardField extends StatelessWidget {
  final String title;
  final String name;

  const CustomMyCardField({super.key, required this.title, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        SizedBox(height: 9),
        Text(
          title,
          style: AppStyles.grey12MediumStyle.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 15),
        Text(
          name,
          style: AppStyles.secondaryHeadLinesStyle.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.blackColor,
          ),
        ),
        SizedBox(height: 15),
        Divider(),
        SizedBox(height: 16),
      ],
    );
  }
}
