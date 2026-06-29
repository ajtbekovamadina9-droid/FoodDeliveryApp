import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';

import '../menu/menu_screen.dart';
import 'restaurant_data.dart'; // Жаңы файлды коштук

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Рестораны", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: restaurantList.length, // Тизмедеги ресторандардын саны
        itemBuilder: (context, index) {
          final restaurant = restaurantList[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildRestaurantCard(context, restaurant: restaurant),
          );
        },
      ),
    );
  }

  Widget _buildRestaurantCard(BuildContext context, {required Restaurant restaurant}) {
    return GestureDetector(
      onTap: () {
        // Кийинки экранга бүтүндөй РЕСТОРАНДЫН ОБЪЕКТИН жиберебиз
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MenuScreen(restaurant: restaurant)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 160,
              decoration: const BoxDecoration(
                color: AppColors.yellow,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: const Center(child: Icon(Icons.restaurant, size: 50, color: AppColors.accent)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(restaurant.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      const SizedBox(height: 4),
                      Text(restaurant.cuisine, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.yellow, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(restaurant.rating, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}