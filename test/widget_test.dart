import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/main.dart';

void main() {
  testWidgets('shows the home page and navigates to profile and products', (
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
  });
}
