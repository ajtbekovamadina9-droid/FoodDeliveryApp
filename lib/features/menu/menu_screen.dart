import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../home/restaurant_data.dart'; // Тизмени кошуу
import 'food_detail_screen.dart';

class MenuScreen extends StatelessWidget {
  final Restaurant restaurant; // Эми String эмес, бүтүндөй ресторан келет
  const MenuScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Жогорку бөлүк
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Text(restaurant.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                        const Icon(Icons.notifications_none, color: Colors.white, size: 28),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text("Доброе утро!", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
                    const Text("Время вкусного завтрака", style: TextStyle(fontSize: 14, color: AppColors.background)),
                    const SizedBox(height: 20),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Поиск блюд...",
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                      ),
                    ),
                  ],
                ),
              ),

              // Категориялар
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 24, bottom: 12),
                child: Text("Категории", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
              ),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 20),
                  children: [
                    _buildCategoryItem("Закуски", Icons.fastfood),
                    _buildCategoryItem("Блюда", Icons.restaurant),
                    _buildCategoryItem("Веган", Icons.eco),
                  ],
                ),
              ),

              // РЕСТОРРАНДЫН ӨЗҮНҮН ТАМАКТАРЫ (Хит продаж)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Меню ресторана", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    Text("Все", style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

              // Динамикалык Грид (Ар бир ресторандын өз тамактары чыгат)
              // Динамикалык Грид (Ар бир ресторандын өз тамактары чыгат)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: restaurant.menu.length, // Тамактардын саны
                  // МЫНА УШУЛ ЖЕРДИ ТУУРАЛАП АЛМАШТЫРЫП КОЙ:
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,         // Сеткада 2ден тамак катар турат
                    crossAxisSpacing: 16,      // Оң-сол капталдарынын ортосу
                    mainAxisSpacing: 16,       // Өйдө-ылдый ортосу
                    childAspectRatio: 0.85,    // Карточканын узун-туура катышы
                  ),
                  itemBuilder: (context, index) {
                    final food = restaurant.menu[index];
                    return _buildRecommendCard(context, food: food);
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String name, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.yellow.withOpacity(0.2), shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textDark)),
        ],
      ),
    );
  }

  Widget _buildRecommendCard(BuildContext context, {required FoodItem food}) {
    return GestureDetector(
      onTap: () {
        // Деталдуу экранга тамакты толугу менен жиберебиз
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FoodDetailScreen(foodName: food.name, foodPrice: food.price)),
        );
      },
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                child: Center(child: Icon(food.icon, color: AppColors.primary, size: 45)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(food.price, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}