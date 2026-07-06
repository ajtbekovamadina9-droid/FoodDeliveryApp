import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';
import '../features/home/home_screen.dart';
import '../features/profile/profile_screen.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFFFFBF7),
    body: Center(child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
  );
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const PlaceholderScreen("Мои заказы"),
    const PlaceholderScreen("Сканирование QR"),
    const PlaceholderScreen("Корзина"),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),

      // ИКОНКАЛАРЫ ЖАНА ТЕКСТТЕРИ БАР КООЗ НАВИГАЦИЯ
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        height: 65.0, // Текст батыш үчүн бийиктигин бир аз чоңойттук
        items: <Widget>[
          _buildNavItem(0, Icons.home_rounded, "Главный"),
          _buildNavItem(1, Icons.assignment_rounded, "Заказы"),
          _buildNavItem(2, Icons.qr_code_scanner_rounded, "QR-код"),
          _buildNavItem(3, Icons.shopping_bag_rounded, "Корзина"),
          _buildNavItem(4, Icons.person_rounded, "Профиль"),
        ],
        color: Colors.white,
        buttonBackgroundColor: AppColors.accent, // Тандалгандагы кызгылт түс
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOutQuint,
        animationDuration: const Duration(milliseconds: 450),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  // Ар бир баскычты текст менен бирге кура турган жардамчы функция
  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 26,
            color: isSelected ? Colors.white : Colors.grey.shade400,
          ),
          // Эгер баскыч тандалса, текстти жашырабыз (себеби тегерекче өйдө чыгат), тандалбаса кооз жазуусу көрүнүп турат
          if (!isSelected) ...[
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}