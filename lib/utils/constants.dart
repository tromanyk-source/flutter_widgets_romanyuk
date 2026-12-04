import 'package:flutter_widgets_romanyuk/models/product.dart';
import 'package:flutter_widgets_romanyuk/models/user.dart';

class AppConstants {
  static const appName = 'Flutter Widgets Lab';
  static const navigationTitles = ['Головна', 'Профіль', 'Товари', 'Віджети'];

  static const sampleUser = User(
    id: 'U001',
    name: 'Олена Коваль',
    email: 'olena@example.com',
  );

  static const sampleProducts = [
    Product(
      id: 'P001',
      name: 'Бездротові навушники',
      description: 'Компактні навушники для щоденного використання',
      price: 59.99,
      imageAsset: 'assets/images/wireless_headphones.png',
    ),
    Product(
      id: 'P002',
      name: 'Настільна лампа',
      description: 'Лампа з регулюванням яскравості',
      price: 34.50,
      imageAsset: 'assets/images/desk_lamp.png',
    ),
    Product(
      id: 'P003',
      name: 'Пляшка для води',
      description: 'Багаторазова пляшка об’ємом 750 мл',
      price: 18.00,
      imageAsset: 'assets/images/water_bottle.png',
    ),
  ];
}
