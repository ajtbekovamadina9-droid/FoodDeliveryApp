import 'package:flutter/material.dart';

class FoodItem {
  final String name;
  final String price;
  final String description;
  final IconData icon;

  FoodItem({
    required this.name,
    required this.price,
    required this.description,
    required this.icon,
  });
}

class Restaurant {
  final String name;
  final String cuisine;
  final String rating;
  final List<FoodItem> menu;

  Restaurant({
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.menu,
  });
}

// Биздин ресторандардын тизмеси
final List<Restaurant> restaurantList = [
  Restaurant(
    name: "Додо Пицца",
    cuisine: "Пицца, Фаст-фуд, Напитки",
    rating: "4.9",
    menu: [
      FoodItem(name: "Пицца Пепперони", price: "500 сом", description: "Классическая пицца с пикантной пепперони, сыром моцарелла и фирменным томатным соусом.", icon: Icons.local_pizza),
      FoodItem(name: "Пицца Маргарита", price: "450 сом", description: "Традиционная пицца со свежими томатами, сыром моцарелла и итальянскими травами.", icon: Icons.local_pizza),
      FoodItem(name: "Додо Стерсы", price: "220 сом", description: "Горячие закуски из куриного филе в хрустящей панировке.", icon: Icons.fastfood),
      FoodItem(name: "Кока-Кола 0.5л", price: "80 сом", description: "Освежающий газированный напиток.", icon: Icons.local_drink),
    ],
  ),
  Restaurant(
    name: "Бургер Хаус",
    cuisine: "Бургеры, Фри, Комбо",
    rating: "4.8",
    menu: [
      FoodItem(name: "Чикен Бургер", price: "240 сом", description: "Шикарный бургер с хрустящей куриной котлетой, свежим салатом и майонезным соусом.", icon: Icons.lunch_dining),
      FoodItem(name: "Чизбургер Премиум", price: "280 сом", description: "Сочная говяжья котлета, расплавленный сыр чеддер, маринованные огурчики и лук.", icon: Icons.lunch_dining),
      FoodItem(name: "Картофель Фри XL", price: "150 сом", description: "Золотистый хрустящий картофель, обжаренный в натуральном масле.", icon: Icons.fastfood),
    ],
  ),
];