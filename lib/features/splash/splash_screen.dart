import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../auth/register_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Анимация үчүн баштапкы абалдар
  double _logoScale = 0.3;     // Башында логотип кичинекей болот
  double _logoOpacity = 0.0;   // Башында тунук (көрүнбөйт)

  @override
  void initState() {
    super.initState();

    // Экран ачылгандан 100 миллисекунддан кийин анимацияны баштайбыз
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _logoScale = 1.0;     // Накталай өлчөмүнө келет
        _logoOpacity = 1.0;   // Толук көрүнүп калат
      });
    });

    // 3.5 секунддан кийин катталуу экранына өтүү
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const RegisterScreen()),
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
            // 1. АНИМАЦИЯЛАНГАН ЛОГОТИП (Масштаб жана Тунуктук)
            AnimatedScale(
              scale: _logoScale,
              duration: const Duration(milliseconds: 1500), // Анимациянын убактысы
              curve: Curves.elasticOut, // Бул касиет логотиптин аягында сонун «секирип» токтошун камсыздайт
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

            // 2. Тексттердин чыгышы (Булар да жай көрүнө баштайт)
            AnimatedOpacity(
              opacity: _logoOpacity,
              duration: const Duration(milliseconds: 1800),
              child: Column(
                children: const [
                  Text(
                    "Rise And Shine!",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "It's Breakfast Time",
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