import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class FoodDetailScreen extends StatefulWidget {
  final String foodName;
  final String foodPrice;
  const FoodDetailScreen({super.key, required this.foodName, required this.foodPrice});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  bool isDelivery = true; // true = Доставка, false = Самовывоз
  int quantity = 1;       // Тамактын саны (порция)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Үстүнкү чоң тегеректелген кызыл/оранжевый фон жана сүрөт орду
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: const Center(
                child: Icon(Icons.fastfood, size: 150, color: Colors.white), // Бул жерге кийин Image.asset коюлат
              ),
            ),
          ),

          // Үстүнкү навигация баскычтары (Назад жана Лайк)
          Positioned(
            top: 40,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.3),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.3),
                  child: const Icon(Icons.favorite_border, color: Colors.white),
                ),
              ],
            ),
          ),

          // 2. Астындагы маалыматтар баракчасы (Скролл болот, эгер текст батпай калса)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.42,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Тамактын аты жана баасы
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.foodName,
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark),
                              ),
                              const SizedBox(height: 4),
                              const Text("с соусом и овощами", style: TextStyle(color: Colors.grey, fontSize: 14)),
                            ],
                          ),
                        ),
                        Text(
                          widget.foodPrice,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.accent),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Рейтинг жана убакыт
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppColors.yellow, size: 20),
                        const SizedBox(width: 4),
                        const Text("4.9", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
                        const SizedBox(width: 24),
                        const Icon(Icons.access_time, color: Colors.grey, size: 20),
                        const SizedBox(width: 4),
                        const Text("20-30 мин", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Алуу ыкмасы (Доставка / Самовывоз)
                    const Text("Способ получения:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildDeliveryTypeButton(title: "Доставка", isSelected: isDelivery, onTap: () => setState(() => isDelivery = true), icon: Icons.delivery_dining),
                        const SizedBox(width: 16),
                        _buildDeliveryTypeButton(title: "Самовывоз", isSelected: !isDelivery, onTap: () => setState(() => isDelivery = false), icon: Icons.storefront),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Курамы (Ingredients)
                    const Text("Состав:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(height: 8),
                    const Text(
                      "Приготавливается из свежих ингредиентов высшего качества: сочное отборное мясо, натуральный сыр чеддер, спелые томаты, свежий салат и наш фирменный секретный соус.",
                      style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 100), // Төмөнкү кнопкага орун калтыруу үчүн
                  ],
                ),
              ),
            ),
          ),

          // 3. Эң астындагы Корзинага кошуу жана Санын тандоо панели (Макеттегидей)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
              ),
              child: Row(
                children: [
                  // Плюс-минус санын тандоо баскычтары
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, color: AppColors.accent),
                          onPressed: () {
                            if (quantity > 1) setState(() => quantity--);
                          },
                        ),
                        Text("$quantity", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                        IconButton(
                          icon: const Icon(Icons.add, color: AppColors.accent),
                          onPressed: () => setState(() => quantity++),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Корзинага кошуу кнопкасы
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 2,
                        ),
                        onPressed: () {
                          // Кийин корзина логикасы ушул жерге жазылат
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isDelivery ? "В корзину (Доставка)" : "В корзину (Самовывоз)",
                              style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.shopping_basket_outlined, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Доставка/Самовывоз тандагыч баскычтын виджети
  Widget _buildDeliveryTypeButton({required String title, required bool isSelected, required VoidCallback onTap, required IconData icon}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isSelected ? Colors.white : AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(color: isSelected ? Colors.white : AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}