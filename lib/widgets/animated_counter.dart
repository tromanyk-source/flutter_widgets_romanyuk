import 'package:material_ui/material_ui.dart';

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
  }) : assert(maxValue >= 0);

  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue.clamp(0, widget.maxValue);
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    )..addStatusListener(_handleAnimationStatus);
    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animationDuration != widget.animationDuration) {
      _controller.duration = widget.animationDuration;
    }

    if (oldWidget.initialValue != widget.initialValue) {
      _value = widget.initialValue.clamp(0, widget.maxValue);
    } else if (oldWidget.maxValue != widget.maxValue) {
      _value = _value.clamp(0, widget.maxValue);
    }
  }

  @override
  void dispose() {
    _controller
      ..removeStatusListener(_handleAnimationStatus)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isAtMaximum = _value == widget.maxValue;
    final progress = widget.maxValue == 0 ? 1.0 : _value / widget.maxValue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Лічильник', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            AnimatedDefaultTextStyle(
              duration: widget.animationDuration,
              style: theme.textTheme.displayMedium!.copyWith(
                color: isAtMaximum
                    ? colors.tertiary
                    : widget.primaryColor ?? colors.primary,
                fontWeight: FontWeight.bold,
              ),
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Text('$_value'),
              ),
            ),
            const SizedBox(height: 16),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progress),
              duration: widget.animationDuration,
              builder: (context, animatedProgress, child) {
                return LinearProgressIndicator(
                  value: animatedProgress,
                  color: isAtMaximum ? colors.tertiary : widget.primaryColor,
                  backgroundColor: colors.surfaceContainerHighest,
                );
              },
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Зменшити',
                  onPressed: _value > 0 ? () => _changeValue(_value - 1) : null,
                  icon: const Icon(Icons.remove),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Збільшити',
                  onPressed: _value < widget.maxValue
                      ? () => _changeValue(_value + 1)
                      : null,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _changeValue(int value) {
    setState(() {
      _value = value;
    });
    _controller.forward(from: 0);
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _controller.reverse();
    }
  }
}
