import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:flutter_widgets_romanyuk/models/product.dart';
import 'package:flutter_widgets_romanyuk/models/user.dart';

class AppState extends ChangeNotifier {
  AppState({this._currentUser});

  List<Product> _favoriteProducts = [];
  Map<String, int> _cartQuantities = {};
  User? _currentUser;
  int _cartItemsCount = 0;

  List<Product> get favoriteProducts =>
      List<Product>.unmodifiable(_favoriteProducts);

  Map<String, int> get cartQuantities =>
      Map<String, int>.unmodifiable(_cartQuantities);

  User? get currentUser => _currentUser;

  int get cartItemsCount => _cartItemsCount;

  bool isFavorite(Product product) =>
      _favoriteProducts.any((favorite) => favorite.id == product.id);

  void setCurrentUser(User? user) {
    if (identical(_currentUser, user)) {
      return;
    }
    _currentUser = user;
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    final updatedFavorites = List<Product>.of(_favoriteProducts);
    final existingIndex = updatedFavorites.indexWhere(
      (favorite) => favorite.id == product.id,
    );
    if (existingIndex == -1) {
      updatedFavorites.add(product);
    } else {
      updatedFavorites.removeAt(existingIndex);
    }
    _favoriteProducts = updatedFavorites;
    notifyListeners();
  }

  void addToCart(Product product) {
    final updatedQuantities = Map<String, int>.of(_cartQuantities);
    updatedQuantities.update(
      product.id,
      (quantity) => quantity + 1,
      ifAbsent: () => 1,
    );
    _cartQuantities = updatedQuantities;
    _cartItemsCount++;
    notifyListeners();
  }

  void removeFromCart(Product product) {
    final quantity = _cartQuantities[product.id];
    if (quantity == null) {
      throw StateError('Product ${product.id} is not in the cart.');
    }

    final updatedQuantities = Map<String, int>.of(_cartQuantities);
    if (quantity == 1) {
      updatedQuantities.remove(product.id);
    } else {
      updatedQuantities[product.id] = quantity - 1;
    }
    _cartQuantities = updatedQuantities;
    _cartItemsCount--;
    notifyListeners();
  }

  void clearCart() {
    if (_cartQuantities.isEmpty) {
      return;
    }
    _cartQuantities = {};
    _cartItemsCount = 0;
    notifyListeners();
  }
}
