import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';

class FoodDetailScreen extends StatefulWidget {
  final String foodName;
  final String foodPrice;
  final String imagePath; // Сүрөттүн жолун кабыл алуучу жаңы өзгөрмө

  const FoodDetailScreen({
    super.key,
    required this.foodName,
    required this.foodPrice,
    required this.imagePath, // Сөзсүз бериле турган кылып коштук
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  String _selectedMethod = "Доставка";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.foodName,
          style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ИКОНКА ОРДУНА СҮРӨТ КОШУЛГАН БОРБОРДУК БЛОК
            Container(
              width: double.infinity,
              height: 200, // Сүрөт жакшы көрүнүшү үчүн бир аз бийик кылдык
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(24),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  widget.imagePath,
                  fit: BoxFit.cover, // Сүрөттү контейнердин ичине толук жаап тургандай кылат
                  errorBuilder: (context, error, stackTrace) {
                    // Эгер сүрөт табылбаса, демейки кооз иконка чыгат
                    return const Center(
                      child: Icon(Icons.fastfood, size: 70, color: AppColors.primary),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.foodName,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
                  ),
                ),
                Text(
                  widget.foodPrice,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.accent),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const Text(
              "Описание блюда",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 6),
            const Text(
              "Свежие ингредиенты, приготовленные по особому рецепту нашего шеф-повара. Наслаждайтесь неповторимым вкусом!",
              style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.4),
            ),

            const SizedBox(height: 24),

            const Text(
              "Способ получения",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedMethod = "Доставка"),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedMethod == "Доставка" ? AppColors.accent : const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedMethod == "Доставка" ? Colors.transparent : Colors.grey.shade200,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.delivery_dining,
                            color: _selectedMethod == "Доставка" ? Colors.white : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Доставка",
                            style: TextStyle(
                              color: _selectedMethod == "Доставка" ? Colors.white : AppColors.textDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedMethod = "Самовывоз"),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedMethod == "Самовывоз" ? AppColors.accent : const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedMethod == "Самовывоз" ? Colors.transparent : Colors.grey.shade200,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.storefront,
                            color: _selectedMethod == "Самовывоз" ? Colors.white : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Самовывоз",
                            style: TextStyle(
                              color: _selectedMethod == "Самовывоз" ? Colors.white : AppColors.textDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Выбрано: $_selectedMethod")),
                  );
                },
                child: const Text(
                  "Понятно",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}