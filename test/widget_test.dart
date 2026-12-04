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

    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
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
}
