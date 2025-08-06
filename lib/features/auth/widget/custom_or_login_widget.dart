import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/styles/app_styles.dart';

class CustomOrLoginWidget extends StatelessWidget {
  const CustomOrLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 105.w, child: Divider(color: Color(0xffE8ECF4))),
        SizedBox(width: 15),
        Text(
          "OR Login with",
          style: AppStyles.black15BoldStyle.copyWith(color: Color(0xff6A707C)),
        ),
        SizedBox(width: 15),

        SizedBox(
          width: 105.w,
          child: Divider(thickness: 1, color: Color(0xffE8ECF4)),
        ),
      ],
    );
  }
}
