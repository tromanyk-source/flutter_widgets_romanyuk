import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_romanyuk/widgets/animated_counter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('increments and stops at the configured maximum', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedCounter(
            initialValue: 1,
            maxValue: 2,
            animationDuration: Duration(milliseconds: 100),
          ),
        ),
      ),
    );

    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.byTooltip('Збільшити'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.byTooltip('Збільшити'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byTooltip('Зменшити'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('clamps the initial value and handles a zero maximum', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AnimatedCounter(initialValue: 8, maxValue: 0)),
      ),
    );

    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byTooltip('Збільшити'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });

  testWidgets('clamps its current value when the maximum changes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedCounter(
            key: ValueKey('counter'),
            initialValue: 3,
            maxValue: 5,
          ),
        ),
      ),
    );
    expect(find.text('3'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedCounter(
            key: ValueKey('counter'),
            initialValue: 3,
            maxValue: 1,
          ),
        ),
      ),
    );

    expect(find.text('1'), findsOneWidget);
  });
}
