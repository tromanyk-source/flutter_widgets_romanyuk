import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/screens/home_screen.dart';
import 'package:flutter_widgets_romanyuk/utils/themes.dart';

void main() {
  runApp(const WidgetsLabApp());
}

class WidgetsLabApp extends StatelessWidget {
  const WidgetsLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Lab',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
