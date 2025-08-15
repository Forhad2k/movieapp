import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:device_preview/device_preview.dart';
import 'package:movieapp/view/screen/splashscreen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Enable DevicePreview only in non-release mode
      builder: (context) => const MyApp(), // Wrap your app inside DevicePreview
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtil
    return ScreenUtilInit(
      designSize: Size(375, 812),  // Design screen size for responsive UI
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          theme: ThemeData(
            fontFamily: 'HelveticaNeue',
          ),
          home:  SplashScreen(),
        );
      },
    );
  }
}
