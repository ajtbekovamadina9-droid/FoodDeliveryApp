import 'package:flutter/material.dart';

class FoodItem {
  final String name;
  final String description;
  final String price;
  final String imagePath; // Бул жерде эми сүрөттүн дареги гана колдонулат

  const FoodItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
  });
}

class Restaurant {
  final String name;
  final List<FoodItem> menu;

  const Restaurant({
    required this.name,
    required this.menu,
  });
}

final List<Restaurant> dummyRestaurants = [

  // 1. ДОДО ПИЦЦА
  Restaurant(
    name: "Додо Пицца",
    menu: [
      const FoodItem(name: "Пицца Маргарита", price: "450 сом", imagePath: "assets/images/pizza.png", description: "сыр моцарелла, томаты, italianские травы, томатный соус"),
      const FoodItem(name: "Пицца Пепперони", price: "520 сом", imagePath: "assets/images/pizza.png", description: "пикантная пепперони, много моцареллы, томатный соус"),
      const FoodItem(name: "Пицца Четыре Сыра", price: "580 сом", imagePath: "assets/images/pizza.png", description: "моцарелла, пармезан, чеддер, блю чиз, соус альфредо"),
      const FoodItem(name: "Пицца Барбекю", price: "550 сом", imagePath: "assets/images/pizza.png", description: "цыпленок, бекон, соус барбекю, красный лук, моцарелла"),
      const FoodItem(name: "Пицца Султан", price: "600 сом", imagePath: "assets/images/pizza.png", description: "халяльный фарш, сладкий перец, томаты, фирменный соус"),
      const FoodItem(name: "Пицца Грибная", price: "480 сом", imagePath: "assets/images/pizza.png", description: "свежие шампиньоны, чесночный соус, моцарелла, лук"),
      const FoodItem(name: "Пицца Гавайская", price: "530 сом", imagePath: "assets/images/pizza.png", description: "сочный ананас, нежный цыпленок, моцарелла, томатный соус"),
      const FoodItem(name: "Пицца Мясная", price: "650 сом", imagePath: "assets/images/pizza.png", description: "цыпленок, ветчина, пепперони, острые колбаски, сыр"),
      const FoodItem(name: "Пицца Карбонара", price: "570 сом", imagePath: "assets/images/pizza.png", description: "бекон, сыры чеддер и пармезан, томаты, соус альфредо, чеснок"),
      const FoodItem(name: "Пицца Овощная", price: "460 сом", imagePath: "assets/images/pizza.png", description: "сладкий перец, томаты, маслины, кубики брынзы, моцарелла"),
      const FoodItem(name: "Пицца Баварская", price: "620 сом", imagePath: "assets/images/pizza.png", description: "колбаски пикантные, горчичный соус, лук, моцарелла"),

      const FoodItem(name: "Кока-Кола 0.5л", price: "70 сом", imagePath: "assets/images/cola.png", description: "классический газированный напиток, охлажденный"),
      const FoodItem(name: "Фанта 0.5л", price: "70 сом", imagePath: "assets/images/cola.png", description: "освежающий газированный напиток со вкусом апельсина"),
      const FoodItem(name: "Спрайт 0.5л", price: "70 сом", imagePath: "assets/images/cola.png", description: "лимонно-лаймовый газированный напиток"),
      const FoodItem(name: "Сок Натуральный 1л", price: "150 сом", imagePath: "assets/images/juice.png", description: "100% натуральный сок без добавления сахара"),
      const FoodItem(name: "Лимонад Лесные Ягоды", price: "130 сом", imagePath: "assets/images/lemonade.png", description: "фирменный ягодный освежающий напиток"),

      const FoodItem(name: "Картошель фри", price: "120 сом", imagePath: "assets/images/fries.png", description: "хрустящий картофель со специями и солью"),
      const FoodItem(name: "Додстер классический", price: "180 сом", imagePath: "assets/images/nuggets.png", description: "горячая закуска с цыпленком, томатами и моцареллой в лаваше"),
      const FoodItem(name: "Куриные наггетсы", price: "160 сом", imagePath: "assets/images/nuggets.png", description: "нежное куриное филе в хрустящей панировке"),
      const FoodItem(name: "Сырные палочки", price: "150 сом", imagePath: "assets/images/fries.png", description: "запеченное тесто с сыром моцарелла и чесночным соусом"),
    ],
  ),

  // 2. БУРГЕР ХАУС
  Restaurant(
    name: "Бургер Хаус",
    menu: [
      const FoodItem(name: "Чизбургер Классик", price: "250 сом", imagePath: "assets/images/burger.png", description: "сочная говяжья котлета, сыр чеддер, маринованные огурцы, горчица"),
      const FoodItem(name: "Дабл Чеддер Бургер", price: "340 сом", imagePath: "assets/images/burger.png", description: "две котлеты из говядины, двойной чеддер, фирменный соус, салат айсберг"),
      const FoodItem(name: "Чикен Бургер", price: "220 сом", imagePath: "assets/images/burger.png", description: "хрустящее куриное филе, майонезный соус, свежие томаты, салат"),
      const FoodItem(name: "BBQ Бургер сочный", price: "290 сом", imagePath: "assets/images/burger.png", description: "говяжья котлета, бекон, карамелизированный лук, соус барбекю"),
      const FoodItem(name: "Шеф Бургер", price: "310 сом", imagePath: "assets/images/burger.png", description: "фирменная булочка, секретный соус шефа, сыр, луковые кольца"),
      const FoodItem(name: "Гранде Бургер XL", price: "420 сом", imagePath: "assets/images/burger.png", description: "огромный бургер с тремя видами соусов, яйцом и сыром"),
      const FoodItem(name: "Острый Мексикано Бургер", price: "300 сом", imagePath: "assets/images/burger.png", description: "говяжья котлета, халапеньо, острый соус чили, сыр чеддер"),
      const FoodItem(name: "Веган Гриль Бургер", price: "260 сом", imagePath: "assets/images/burger.png", description: "растительная котлета, овощи гриль, постный соус, булочка"),

      const FoodItem(name: "Кока-Кола 0.5л", price: "70 сом", imagePath: "assets/images/cola.png", description: "классический сильногазированный напиток"),
      const FoodItem(name: "Молочный коктейль Клубника", price: "140 сом", imagePath: "assets/images/lemonade.png", description: "густой коктейль из натурального молока и клубничного сиропа"),
      const FoodItem(name: "Молочный коктейль Шоколад", price: "140 сом", imagePath: "assets/images/lemonade.png", description: "сливочный коктейль с добавлением бельгийского шоколада"),
      const FoodItem(name: "Холодный чай Лимон", price: "80 сом", imagePath: "assets/images/cola.png", description: "чайный прохладительный напиток с лимонным соком"),

      const FoodItem(name: "Картошель по-деревенски", price: "140 сом", imagePath: "assets/images/fries.png", description: "крупные дольки запеченного картофеля с зеленью"),
      const FoodItem(name: "Луковые кольца фри", price: "130 сом", imagePath: "assets/images/fries.png", description: "обжаренные во фритюре колечки лука в панировке"),
      const FoodItem(name: "Куриные крылышки BBQ", price: "220 сом", imagePath: "assets/images/wings.png", description: "острые крылышки, глазированные в соусе барбекю"),
      const FoodItem(name: "Крипс гренки", price: "110 сом", imagePath: "assets/images/fries.png", description: "чесночные ржаные гренки с белым соусом"),
    ],
  ),

  // 3. KFC
  Restaurant(
    name: "KFC",
    menu: [
      const FoodItem(name: "Шефбургер Делюкс", price: "240 сом", imagePath: "assets/images/burger.png", description: "острое куриное филе в панировке, бекон, сыр, томаты, салат"),
      const FoodItem(name: "Твистер Острый", price: "210 сом", imagePath: "assets/images/nuggets.png", description: "кусочки курицы, томаты, салат и майонез, завернутые в лепешку"),
      const FoodItem(name: "Боксмастер с филе", price: "280 сом", imagePath: "assets/images/nuggets.png", description: "куриное филе, картофельный оладушек, сыр, томаты в лепешке"),
      const FoodItem(name: "Майти Зингер", price: "320 сом", imagePath: "assets/images/burger.png", description: "два острых куриных филе, двойной сыр, майонез, булочка с кунжутом"),
      const FoodItem(name: "Такос Куриный", price: "130 сом", imagePath: "assets/images/nuggets.png", description: "маленькая тортилья, стрипс, салат и соус сырный"),

      const FoodItem(name: "Кока-Кола 0.5л", price: "70 сом", imagePath: "assets/images/cola.png", description: "прохладительный напиток со льдом"),
      const FoodItem(name: "Кофе Капучино", price: "130 сом", imagePath: "assets/images/coffee.png", description: "бодрящий зерновой кофе с густой молочной пенкой"),
      const FoodItem(name: "Кофе Американо", price: "100 сом", imagePath: "assets/images/coffee.png", description: "классический крепкий черный кофе"),
      const FoodItem(name: "Горячий Чай", price: "60 сом", imagePath: "assets/images/coffee.png", description: "черный или зеленый чай на выбор"),

      const FoodItem(name: "Острые Крылышки (5 шт)", price: "230 сом", imagePath: "assets/images/wings.png", description: "фирменные панированные крылышки со вкусом чили"),
      const FoodItem(name: "Острые Крылышки (8 шт)", price: "340 сом", imagePath: "assets/images/wings.png", description: "большая порция хрустящих острых крыльев"),
      const FoodItem(name: "Ножки KFC (3 шт)", price: "260 сом", imagePath: "assets/images/wings.png", description: "сочные куриные голени в хрустящей оригинальной панировке"),
      const FoodItem(name: "Картошель Фри стандарт", price: "110 сом", imagePath: "assets/images/fries.png", description: "золотистый картофель фри средняя порция"),
      const FoodItem(name: "Стрипсы (5 шт)", price: "200 сом", imagePath: "assets/images/nuggets.png", description: "нежное куриное филе без кости в оригинальной панировке"),
    ],
  ),

  // 4. СУШИ ВЕСЛА
  Restaurant(
    name: "Суши Весла",
    menu: [
      const FoodItem(name: "Ролл Филадельфия", price: "480 сом", imagePath: "assets/images/sushi.png", description: "вежий лосось, сливочный сыр крем-чиз, рис, нори, огурец"),
      const FoodItem(name: "Ролл Калифорния", price: "420 сом", imagePath: "assets/images/sushi.png", description: "снежный краб, икра тобико, авокадо, японский майонез, рис"),
      const FoodItem(name: "Запеченный ролл", price: "520 сом", imagePath: "assets/images/sushi.png", description: "рис, нори, запеченная шапочка из мидий с майонезом и унаги соусом"),
      const FoodItem(name: "Ролл Канада с угрем", price: "580 сом", imagePath: "assets/images/sushi.png", description: "копченый угорь, сливочный сыр, кунжут, соус унаги, рис"),
      const FoodItem(name: "Темпура Сяке Ролл", price: "490 сом", imagePath: "assets/images/sushi.png", description: "горячий ролл во фритюре с лососем и зеленым луком"),
      const FoodItem(name: "Ролл Дракон", price: "610 сом", imagePath: "assets/images/sushi.png", description: "угорь, авокадо, тобико, соус спайси, стружка тунца"),

      const FoodItem(name: "Японский лимонад", price: "160 сом", imagePath: "assets/images/lemonade.png", description: "натуральный цитрусовый лимонад с добавлением мяты"),
      const FoodItem(name: "Зеленый чай Сенча", price: "120 сом", imagePath: "assets/images/cola.png", description: "традиционный японский зеленый чай"),
      const FoodItem(name: "Вода без газа", price: "50 сом", imagePath: "assets/images/cola.png", description: "очищенная питьевая минеральная вода"),

      const FoodItem(name: "Салат Чука", price: "190 сом", imagePath: "assets/images/sushi.png", description: "маринованные водоросли чука с ореховым соусом гамадари"),
      const FoodItem(name: "Суп Мисо", price: "210 сом", imagePath: "assets/images/soup.png", description: "традиционный японский бульон с водорослями вакаме и тофу"),
      const FoodItem(name: "Креветки Темпура", price: "320 сом", imagePath: "assets/images/nuggets.png", description: "королевские креветки в воздушном кляре"),
      const FoodItem(name: "Рис с овощами вок", price: "240 сом", imagePath: "assets/images/sushi.png", description: "обжаренный японский рис с миксом свежих овощей и соевым соусом"),
    ],
  ),
];