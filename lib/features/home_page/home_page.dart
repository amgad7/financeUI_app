import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/core/styles/app_images.dart';
import 'package:finance_app/core/styles/app_styles.dart';
import 'package:finance_app/features/home_page/widgets/carousel_widget.dart';
import 'package:finance_app/features/home_page/widgets/custom_home_page_item.dart';
import 'package:finance_app/features/home_page/widgets/top_profile_notification_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(height: 19),
          TopProfileNotificationWidget(),
          SizedBox(height: 24),
          CustomCarouselWidget(),
          SizedBox(height: 24),
          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.sp,
                mainAxisSpacing: 8.sp,
              ),
              children: [
                CustomHomePageItem(
                  title: "Send money",
                  icon: Icons.send,
                  description: "Take acc to acc",
                ),
                CustomHomePageItem(
                  title: "Pay the bill",
                  icon: Icons.wallet,
                  description: "Lorem ipsum",
                ),
                CustomHomePageItem(
                  title: "Request",
                  icon: Icons.send,
                  description: "Lorem ipsum",
                ),
                CustomHomePageItem(
                  title: "Contact",
                  icon: Icons.contact_emergency,
                  description: "Lorem ipsum",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
