import 'package:material_ui/material_ui.dart';

enum CustomButtonStyle { primary, secondary, danger, outline }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.style = CustomButtonStyle.primary,
    this.icon,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final CustomButtonStyle style;
  final Widget? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foregroundColor = switch (style) {
      CustomButtonStyle.primary => colors.onPrimary,
      CustomButtonStyle.secondary => colors.onSecondaryContainer,
      CustomButtonStyle.danger => colors.onError,
      CustomButtonStyle.outline => colors.primary,
    };
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: foregroundColor,
            ),
          )
        else if (icon != null)
          IconTheme(
            data: IconThemeData(color: foregroundColor, size: 18),
            child: icon!,
          ),
        if (isLoading || icon != null) const SizedBox(width: 8),
        Flexible(
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );

    final callback = isLoading ? null : onPressed;
    return switch (style) {
      CustomButtonStyle.primary => FilledButton(
        onPressed: callback,
        child: content,
      ),
      CustomButtonStyle.secondary => FilledButton.tonal(
        onPressed: callback,
        child: content,
      ),
      CustomButtonStyle.danger => FilledButton(
        onPressed: callback,
        style: FilledButton.styleFrom(
          backgroundColor: colors.error,
          foregroundColor: colors.onError,
        ),
        child: content,
      ),
      CustomButtonStyle.outline => OutlinedButton(
        onPressed: callback,
        child: content,
      ),
    };
  }
}
