import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state.dart';

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final appState = context
        .dependOnInheritedWidgetOfExactType<AppStateScope>()
        ?.notifier;
    if (appState == null) {
      throw FlutterError(
        'AppStateScope.of() called without an AppStateScope ancestor.',
      );
    }
    return appState;
  }
}
