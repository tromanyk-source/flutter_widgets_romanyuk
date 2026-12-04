import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/models/product.dart';
import 'package:flutter_widgets_romanyuk/models/user.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state.dart';

const _product = Product(
  id: 'P001',
  name: 'Навушники',
  description: 'Навушники для тесту',
  price: 49.99,
);

void main() {
  late AppState appState;

  setUp(() {
    appState = AppState();
  });

  tearDown(() {
    appState.dispose();
  });

  test('toggles favorites by product id and exposes an immutable list', () {
    appState.toggleFavorite(_product);
    expect(appState.isFavorite(_product), isTrue);
    expect(appState.favoriteProducts, [_product]);
    expect(
      () => appState.favoriteProducts.add(_product),
      throwsUnsupportedError,
    );

    appState.toggleFavorite(_product);
    expect(appState.favoriteProducts, isEmpty);
    expect(appState.isFavorite(_product), isFalse);
  });

  test('tracks cart quantities and item count when adding and removing', () {
    appState.addToCart(_product);
    appState.addToCart(_product);
    expect(appState.cartQuantities, {'P001': 2});
    expect(appState.cartItemsCount, 2);

    appState.removeFromCart(_product);
    expect(appState.cartQuantities, {'P001': 1});
    expect(appState.cartItemsCount, 1);

    appState.removeFromCart(_product);
    expect(appState.cartQuantities, isEmpty);
    expect(appState.cartItemsCount, 0);
    expect(() => appState.removeFromCart(_product), throwsStateError);
  });

  test('clears the cart and stores the current user', () {
    const user = User(id: 'U001', name: 'Олена', email: 'olena@example.com');
    appState.setCurrentUser(user);
    expect(appState.currentUser, same(user));

    appState.addToCart(_product);
    appState.clearCart();
    expect(appState.cartQuantities, isEmpty);
    expect(appState.cartItemsCount, 0);
  });
}
