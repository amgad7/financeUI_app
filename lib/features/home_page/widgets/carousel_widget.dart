import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:finance_app/features/home_page/widgets/card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCarouselWidget extends StatefulWidget {
  const CustomCarouselWidget({super.key});

  @override
  State<CustomCarouselWidget> createState() => _CustomCarouselWidgetState();
}

class _CustomCarouselWidgetState extends State<CustomCarouselWidget> {
  double currentIndexPage = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 263.h,
            padEnds: false,
            viewportFraction: 0.7,
            enlargeCenterPage: true,
            enlargeFactor: 0.2,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndexPage = index.toDouble();
              });
            },
          ),

          items: [
            CardItem(
              cardName: "X-Card",
              cardDate: "12/24",
              cardNumber: "****  3434",
              cardMoney: "23400",
            ),
            CardItem(
              cardName: "M-Card",
              cardDate: "7/30",
              cardNumber: "****  9659",
              cardMoney: "132396",
            ),
            CardItem(
              cardName: "W-Card",
              cardDate: "10/5",
              cardNumber: "****  4258",
              cardMoney: "90305",
            ),
          ],
        ),
        SizedBox(height: 16),

        DotsIndicator(
          dotsCount: 3,
          position: currentIndexPage,
          decorator: DotsDecorator(
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
        ),
      ],
    );
  }
}
