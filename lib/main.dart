import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_zag/features/weather/view/weather_views.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'features/weather/manger/weather_provider.dart';
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_ , child) {
        return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  WeatherViews(),
    );
      },
    );
  }
}









