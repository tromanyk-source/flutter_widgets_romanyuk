import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state_scope.dart';
import 'package:flutter_widgets_romanyuk/widgets/profile_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user =
        AppStateScope.of(context).currentUser ?? AppConstants.sampleUser;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                children: [
                  Text('Мій профіль', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  ProfileWidget(
                    user: user,
                    isCompact: constraints.maxWidth < 480,
                    onEditPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Редагування профілю поки недоступне'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
