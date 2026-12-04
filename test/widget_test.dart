import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/main.dart';

void main() {
  testWidgets('navigates between home, profile, products, and showcase', (
    tester,
  ) async {
    await tester.pumpWidget(const WidgetsLabApp());

    expect(find.text('Вітаю у Flutter Widgets Lab!'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Олена Коваль'), findsOneWidget);
    expect(find.text('olena@example.com'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(Icons.shopping_bag_outlined),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Бездротові навушники'), findsOneWidget);
    expect(find.text('Настільна лампа'), findsOneWidget);
    await tester.tap(find.byTooltip('Додати в кошик').first);
    await tester.pumpAndSettle();
    expect(find.text('У кошику: 1'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(Icons.widgets_outlined),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Бібліотека компонентів'), findsOneWidget);
    expect(find.text('Компактний вигляд'), findsOneWidget);
  });

  testWidgets(
    'shares favorites and cart state between product and showcase screens',
    (tester) async {
      await tester.pumpWidget(const WidgetsLabApp());

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(Icons.shopping_bag_outlined),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Додати до обраного').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Додати в кошик').first);
      await tester.pumpAndSettle();

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(Icons.widgets_outlined),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Обране: 1 · Кошик: 1'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.byIcon(Icons.shopping_bag_outlined),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('У кошику: 1'), findsOneWidget);
      expect(find.text('В обраному: 1'), findsOneWidget);
      expect(find.byTooltip('Прибрати з обраного'), findsOneWidget);
    },
  );

  testWidgets('uses a side rail and product grid on wide screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const WidgetsLabApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Товари'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('У кошику: 0'), findsOneWidget);
    expect(find.byKey(const Key('product-image-P001')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
