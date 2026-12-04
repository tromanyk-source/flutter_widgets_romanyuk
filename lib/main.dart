import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/screens/home_screen.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state_scope.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/utils/themes.dart';

void main() {
  runApp(const WidgetsLabApp());
}

class WidgetsLabApp extends StatefulWidget {
  const WidgetsLabApp({super.key});

  @override
  State<WidgetsLabApp> createState() => _WidgetsLabAppState();
}

class _WidgetsLabAppState extends State<WidgetsLabApp> {
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState(currentUser: AppConstants.sampleUser);
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      appState: _appState,
      child: MaterialApp(
        title: 'Flutter Widgets Lab',
        theme: AppTheme.light,
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
