import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/models/product.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_card.dart';
import 'package:material_ui/material_ui.dart';

const _product = Product(
  id: 'P001',
  name: 'Навушники',
  description: 'Навушники для тесту',
  price: 49.99,
);

Widget _app(ProductCard card) => MaterialApp(
  home: Scaffold(body: ListView(children: [card])),
);

void main() {
  testWidgets('toggles favorite and reports favorite and cart actions', (
    tester,
  ) async {
    var favoriteChanges = 0;
    var cartAdds = 0;
    await tester.pumpWidget(
      _app(
        ProductCard(
          product: _product,
          onFavoriteToggle: () => favoriteChanges++,
          onAddToCart: () => cartAdds++,
        ),
      ),
    );

    expect(find.text('Навушники'), findsOneWidget);
    await tester.tap(find.byTooltip('Додати до обраного'));
    await tester.pumpAndSettle();
    expect(favoriteChanges, 1);
    expect(find.byTooltip('Прибрати з обраного'), findsOneWidget);

    await tester.tap(find.byTooltip('Додати в кошик'));
    await tester.pumpAndSettle();
    expect(cartAdds, 1);
  });

  testWidgets('a horizontal swipe toggles the favorite state', (tester) async {
    var favoriteChanges = 0;
    await tester.pumpWidget(
      _app(
        ProductCard(
          product: _product,
          onFavoriteToggle: () => favoriteChanges++,
        ),
      ),
    );

    await tester.fling(find.byType(ProductCard), const Offset(300, 0), 800);
    await tester.pumpAndSettle();

    expect(favoriteChanges, 1);
    expect(find.byTooltip('Прибрати з обраного'), findsOneWidget);
  });

  testWidgets('tapping the image zooms it', (tester) async {
    await tester.pumpWidget(_app(const ProductCard(product: _product)));

    expect(find.byKey(const Key('product-artwork-P001')), findsOneWidget);

    await tester.tap(find.byKey(const Key('product-image-tap-area')));
    await tester.pumpAndSettle();

    final imageScale = tester.widget<AnimatedScale>(
      find.descendant(
        of: find.byKey(const Key('product-image-tap-area')),
        matching: find.byType(AnimatedScale),
      ),
    );
    expect(imageScale.scale, 1.12);
  });

  testWidgets('shows an animated loading placeholder', (tester) async {
    await tester.pumpWidget(
      _app(const ProductCard(product: _product, isLoading: true)),
    );

    expect(find.byKey(const Key('product-card-shimmer')), findsOneWidget);
    expect(find.bySemanticsLabel('Завантаження товару'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
