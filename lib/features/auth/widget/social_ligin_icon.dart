import 'package:flutter/material.dart';

import '../../../core/styles/app_images.dart';
import 'custom_icon_button.dart';

class SocialLiginIcon extends StatelessWidget {
  const SocialLiginIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomIconButton(iconPath: AppImages.faceBookIconSvg),
        CustomIconButton(iconPath: AppImages.googleIconSvg),
        CustomIconButton(iconPath: AppImages.appleBookIconSvg),
      ],
    );
  }
}
