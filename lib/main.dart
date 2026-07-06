import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:fooddeliveryapp/features/waiter/waiter_screen.dart';
import 'core/constants/colors.dart';
import 'features/splash/splash_screen.dart';


void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Релиз версияда өчүп, код жазып жатканда иштейт
      builder: (context) => const FoodDeliveryApp(),
    ),
  );
}

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery App',
      useInheritedMediaQuery: true, // Device Preview үчүн маанилүү
      locale: DevicePreview.locale(context), // Тилдерди тууралоо
      builder: DevicePreview.appBuilder, // Экранды телефондун ичине салат
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const SplashScreen(),
    );
  }
}