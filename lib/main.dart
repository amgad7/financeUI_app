import 'package:device_preview/device_preview.dart';
import 'package:finance_app/core/styles/theme_data.dart';
import 'package:finance_app/features/onBording_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routing/route_generation_config.dart';

void main() {
  runApp(DevicePreview(builder: (context) => MyApp(),),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp.router(
          routerConfig: RouteGenerationConfig.goRouter,
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: AppThemeData.lightTheme,
        );
      },
    );
  }
}
