import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_images.dart';
import 'package:finance_app/features/my_card_page/widgets/custom_top_my_card.dart';
import 'package:finance_app/features/my_profile/custom_my_card_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styles/app_styles.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 16),
            CustomTopMyCard(),
            SizedBox(height: 39),
            Align(
              alignment: Alignment.center,
              child: Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: ClipOval(
                  child: Image.asset(AppImages.profile, fit: BoxFit.fill),
                ),
              ),
            ),
            CustomMyCardField(title: "Full Name", name: "Amgad Ahmed Osman Eid"),
            CustomMyCardField(title: "Email", name: "13239659amgad@gmail.com"),
            CustomMyCardField(title: "Phone Number", name: "01013239659"),
            CustomMyCardField(title: "Address", name: "Tanta, Egypt"),
          ],
        ),
      ),
    );
  }
}
