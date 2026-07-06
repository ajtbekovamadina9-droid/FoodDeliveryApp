import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';
import '../home/restaurant_data.dart';
import 'food_detail_screen.dart';
import '../cart/cart_screen.dart';

int globalCartCount = 0;

class MenuScreen extends StatefulWidget {
  final Restaurant restaurant;
  const MenuScreen({super.key, required this.restaurant});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final ItemScrollController _itemScrollController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener = ItemPositionsListener.create();

  List<Map<String, dynamic>> _categories = [];
  List<dynamic> _listElements = [];
  int _activeCategoryIndex = 0;
  bool _isAutoScrolling = false;

  @override
  void initState() {
    super.initState();
    _prepareMenuData();

    _itemPositionsListener.itemPositions.addListener(() {
      if (_isAutoScrolling) return;

      final positions = _itemPositionsListener.itemPositions.value;
      if (positions.isNotEmpty) {
        int minVisibleIndex = positions
            .map((position) => position.index)
            .reduce((min, index) => index < min ? index : min);

        for (int i = _categories.length - 1; i >= 0; i--) {
          if (minVisibleIndex >= _categories[i]['listIndex']) {
            if (_activeCategoryIndex != i) {
              setState(() {
                _activeCategoryIndex = i;
              });
            }
            break;
          }
        }
      }
    });
  }

  void _prepareMenuData() {
    final menu = widget.restaurant.menu;

    final mainItems = menu.where((f) =>
    f.name.toLowerCase().contains('пицца') ||
        f.name.toLowerCase().contains('бургер') ||
        f.name.toLowerCase().contains('ролл') ||
        f.name.toLowerCase().contains('твистер') ||
        f.name.toLowerCase().contains('боксмастер')).toList();

    final drinks = menu.where((f) =>
    f.name.toLowerCase().contains('кола') ||
        f.name.toLowerCase().contains('пепси') ||
        f.name.toLowerCase().contains('сок') ||
        f.name.toLowerCase().contains('чай') ||
        f.name.toLowerCase().contains('кофе') ||
        f.name.toLowerCase().contains('лимонад') ||
        f.name.toLowerCase().contains('коктейль')).toList();

    final snacks = menu.where((f) => !mainItems.contains(f) && !drinks.contains(f)).toList();

    _listElements = [];
    _categories = [];

    String mainTitle = "Главное";
    if (widget.restaurant.name.contains("Пицца")) mainTitle = "Пицца";
    if (widget.restaurant.name.contains("Бургер") || widget.restaurant.name.contains("KFC")) mainTitle = "Бургеры";
    if (widget.restaurant.name.contains("Суши")) mainTitle = "Роллы";

    if (mainItems.isNotEmpty) {
      _categories.add({'title': mainTitle, 'listIndex': _listElements.length});
      _listElements.add(mainTitle);
      _addFoodItemsToElements(mainItems);
    }
    if (drinks.isNotEmpty) {
      _categories.add({'title': 'Напитки', 'listIndex': _listElements.length});
      _listElements.add('Напитки');
      _addFoodItemsToElements(drinks);
    }
    if (snacks.isNotEmpty) {
      _categories.add({'title': 'Закуски', 'listIndex': _listElements.length});
      _listElements.add('Закуски');
      _addFoodItemsToElements(snacks);
    }
  }

  void _addFoodItemsToElements(List<FoodItem> items) {
    for (int i = 0; i < items.length; i += 2) {
      if (i + 1 < items.length) {
        _listElements.add([items[i], items[i + 1]]);
      } else {
        _listElements.add([items[i]]);
      }
    }
  }

  void _scrollToCategory(int categoryIndex) {
    setState(() {
      _activeCategoryIndex = categoryIndex;
      _isAutoScrolling = true;
    });

    int targetIndex = _categories[categoryIndex]['listIndex'];

    _itemScrollController.scrollTo(
      index: targetIndex,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    ).then((_) {
      _isAutoScrolling = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: globalCartCount > 0
          ? Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
          ],
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen()));
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.shopping_bag, color: Colors.white),
                    const SizedBox(width: 10),
                    Text(
                      "Id Корзина  •  $globalCartCount шт",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                Row(
                  children: const [
                    Text("Посмотреть", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    SizedBox(width: 5),
                    Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                  ],
                )
              ],
            ),
          ),
        ),
      )
          : null,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                      Expanded(
                        child: Text(
                          widget.restaurant.name,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.assignment_outlined, color: Colors.white, size: 26),
                        onPressed: () {},
                      ),
                    ],
                  ),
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
            const SizedBox(height: 16),

            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = _activeCategoryIndex == index;
                  return GestureDetector(
                    onTap: () => _scrollToCategory(index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.accent : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
                      ),
                      child: Center(
                        child: Text(
                          _categories[index]['title'],
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: _listElements.isEmpty
                  ? const Center(child: Text("Меню пустует"))
                  : ScrollablePositionedList.builder(
                itemScrollController: _itemScrollController,
                itemPositionsListener: _itemPositionsListener,
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 80),
                itemCount: _listElements.length,
                itemBuilder: (context, index) {
                  final element = _listElements[index];

                  if (element is String) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        element,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      ),
                    );
                  }

                  if (element is List<FoodItem>) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: FoodCardWidget(
                              food: element[0],
                              onCartChanged: () => setState(() {}),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: element.length > 1
                                ? FoodCardWidget(
                              food: element[1],
                              onCartChanged: () => setState(() {}),
                            )
                                : const SizedBox(),
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FoodCardWidget extends StatefulWidget {
  final FoodItem food;
  final VoidCallback onCartChanged;
  const FoodCardWidget({super.key, required this.food, required this.onCartChanged});

  @override
  State<FoodCardWidget> createState() => _FoodCardWidgetState();
}

class _FoodCardWidgetState extends State<FoodCardWidget> {
  int _quantity = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FoodDetailScreen(
              foodName: widget.food.name,
              foodPrice: widget.food.price,
              // Сүрөттүн жолун деталдык экранга жөнөтөбүз
              imagePath: widget.food.imagePath,
            ),
          ),
        );
      },
      child: Container(
        height: 225,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    // БУЛ ЖЕРДЕ ЭМИ СҮРӨТ ЧЫГАТ. ЭГЕР КАТА БОЛСО, КАТА КӨРСӨТПӨЙ ТАЗА ТУРАТ
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.asset(
                        widget.food.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Эгер папкада сүрөт жок болсо же ката кетсе, ушул демейки иконка чыгып калат
                          return const Center(child: Icon(Icons.fastfood, color: AppColors.primary, size: 40));
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    right: 8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: const [
                              Icon(Icons.star, size: 12, color: Colors.amber),
                              SizedBox(width: 2),
                              Text("4.8", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black87)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(8)),
                          child: const Text("20-30 мин", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(widget.food.description, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(widget.food.price, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFF5F5F5), width: 1))),
              child: _quantity == 0
                  ? InkWell(
                onTap: () {
                  setState(() {
                    _quantity = 1;
                    globalCartCount++;
                  });
                  widget.onCartChanged();
                },
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                child: Container(
                  height: 38,
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_bag_outlined, size: 16, color: AppColors.accent),
                      const SizedBox(width: 4),
                      Text("В корзину", style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w600, fontSize: 12)),
                    ],
                  ),
                ),
              )
                  : SizedBox(
                height: 38,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, color: AppColors.accent, size: 16),
                      onPressed: () {
                        setState(() {
                          if (_quantity > 0) {
                            _quantity--;
                            globalCartCount--;
                          }
                        });
                        widget.onCartChanged();
                      },
                    ),
                    Text("$_quantity", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    IconButton(
                      icon: const Icon(Icons.add, color: AppColors.accent, size: 16),
                      onPressed: () {
                        setState(() {
                          _quantity++;
                          globalCartCount++;
                        });
                        widget.onCartChanged();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}