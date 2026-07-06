import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _logoScale = 0.3;
  double _logoOpacity = 0.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _logoScale = 1.0;
        _logoOpacity = 1.0;
      });
    });

    // 3.5 секунддан кийин Onboarding экранына өтүү
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: _logoScale,
              duration: const Duration(milliseconds: 1500),
              curve: Curves.elasticOut,
              child: AnimatedOpacity(
                opacity: _logoOpacity,
                duration: const Duration(milliseconds: 1000),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.bakery_dining, size: 70, color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 32),
            AnimatedOpacity(
              opacity: _logoOpacity,
              duration: const Duration(milliseconds: 1800),
              child: Column(
                children: const [
                  // Үчүнчү вариант: Башкы кооз жазуу
                  Text(
                    "Твой личный шеф-повар",
                    style: TextStyle(
                      fontSize: 26, // Арип сонун батыш үчүн бир аз кичирейтилди
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  // Астындагы түшүндүрмө жазуу
                  Text(
                    "Еда из ресторанов за пару кликов",
                    style: TextStyle(fontSize: 16, color: AppColors.background, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}