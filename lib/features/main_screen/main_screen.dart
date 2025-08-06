import 'package:finance_app/core/styles/app_colors.dart';
import 'package:finance_app/features/home_page/home_page.dart';
import 'package:finance_app/features/my_card_page/My_card_page.dart';
import 'package:finance_app/features/my_profile/my_profile.dart';
import 'package:finance_app/features/statistic/statistic_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List<Widget> Screens = [
    HomePage(),
    StatisticScreen(),
    Container(),
    MyCardPage(),
    MyProfile()
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },

          currentIndex: currentIndex,

          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.manage_history, size: 30),
              label: "Statistic",
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 56.sp,
                height: 56.sp,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryColor,
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 20.sp,
                  height: 20.sp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add,
                      color: AppColors.primaryColor.withOpacity(0.9),
                    ),
                  ),
                ),
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.wallet, size: 30),
              label: "My Card",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 30),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
