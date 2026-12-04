import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/widgets/custom_button.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('calls the callback when enabled', (tester) async {
    var pressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Продовжити',
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Продовжити'));
    await tester.pump();

    expect(pressed, isTrue);
  });

  testWidgets('shows progress and disables interaction while loading', (
    tester,
  ) async {
    var pressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Зберегти',
            isLoading: true,
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.text('Зберегти'));
    await tester.pump();

    expect(pressed, isFalse);
  });

  testWidgets('renders outline and danger variants', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              CustomButton(
                text: 'Скасувати',
                style: CustomButtonStyle.outline,
                onPressed: null,
              ),
              CustomButton(
                text: 'Видалити',
                style: CustomButtonStyle.danger,
                onPressed: null,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(OutlinedButton), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
    expect(find.text('Скасувати'), findsOneWidget);
    expect(find.text('Видалити'), findsOneWidget);
  });
}
