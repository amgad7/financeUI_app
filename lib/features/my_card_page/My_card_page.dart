import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/features/auth/widget/back_button_widget.dart';
import 'package:finance_app/features/my_card_page/widgets/custom_top_my_card.dart';
import 'package:finance_app/features/my_card_page/widgets/custum_visa_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styles/app_colors.dart';

class MyCardPage extends StatelessWidget {
  const MyCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(height: 16),
       CustomTopMyCard(),
          SizedBox(height: 24),
          CustomVisaItem(
            color: Color(0xff2C7B7B),
            image: "assets/images/visa.png",
            visaName: "X-Card",
            visaMoney: "23400",
            visaNumber: "****  3434",
            date: "12/24",
          ),
          SizedBox(height: 24),
          CustomVisaItem(
            color: Color(0xffFF7438).withOpacity(0.9),
            image: "assets/images/visa.png",
            visaName: "M-Card",
            visaMoney: "96598",
            visaNumber: "****  1323",
            date: "9/30",
          ),
        ],
      ),
    );
  }
}
