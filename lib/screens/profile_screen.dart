import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppConstants.sampleUser;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 40,
                  child: Text(
                    user.initials,
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 16),
                Text(user.name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(user.email, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                const Text(
                  'Профільний екран. Пізніше його вміст буде винесено '
                  'у reusable ProfileWidget.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
