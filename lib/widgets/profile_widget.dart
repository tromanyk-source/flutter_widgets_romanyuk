import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/models/user.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
    required this.user,
    this.onEditPressed,
    this.isCompact = false,
  });

  final User user;
  final VoidCallback? onEditPressed;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = isCompact || constraints.maxWidth < 420;
        final avatar = CircleAvatar(
          radius: 32,
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          backgroundImage: user.avatarUrl == null
              ? null
              : NetworkImage(user.avatarUrl!),
          child: user.avatarUrl == null
              ? Text(user.initials, style: theme.textTheme.titleLarge)
              : null,
        );
        final identity = Column(
          crossAxisAlignment: compact
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Text(
              user.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              user.email,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        );
        final editButton = onEditPressed == null
            ? const SizedBox.shrink()
            : IconButton(
                onPressed: onEditPressed,
                tooltip: 'Редагувати профіль',
                icon: const Icon(Icons.edit_outlined),
              );

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: compact
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      avatar,
                      const SizedBox(height: 12),
                      identity,
                      if (onEditPressed != null) ...[
                        const SizedBox(height: 8),
                        editButton,
                      ],
                    ],
                  )
                : Row(
                    children: [
                      avatar,
                      const SizedBox(width: 16),
                      Expanded(child: identity),
                      editButton,
                    ],
                  ),
          ),
        );
      },
    );
  }
}
