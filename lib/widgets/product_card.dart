import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/models/product.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite,
    this.onFavoriteToggle,
    this.onAddToCart,
    this.isLoading = false,
  });

  final Product product;
  final bool? isFavorite;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onAddToCart;
  final bool isLoading;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _localIsFavorite = false;
  bool _isImageZoomed = false;

  bool get _isFavorite => widget.isFavorite ?? _localIsFavorite;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: widget.isLoading ? null : _handleSwipe,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: widget.isLoading
            ? const _ProductCardShimmer()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    key: const Key('product-image-tap-area'),
                    onTap: () {
                      setState(() {
                        _isImageZoomed = !_isImageZoomed;
                      });
                    },
                    child: ClipRect(
                      child: AnimatedScale(
                        scale: _isImageZoomed ? 1.12 : 1,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOut,
                        child: SizedBox(
                          height: 170,
                          child: _buildImage(context),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.product.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '\$${widget.product.price.toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            _TapScaleButton(
                              tooltip: _isFavorite
                                  ? 'Прибрати з обраного'
                                  : 'Додати до обраного',
                              icon: _isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: _isFavorite
                                  ? Theme.of(context).colorScheme.error
                                  : null,
                              onPressed: _toggleFavorite,
                            ),
                            _TapScaleButton(
                              tooltip: 'Додати в кошик',
                              icon: Icons.add_shopping_cart,
                              onPressed: widget.onAddToCart,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    final imageUrl = widget.product.imageUrl;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _imagePlaceholder(context),
      );
    }
    return _imagePlaceholder(context);
  }

  Widget _imagePlaceholder(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: 48,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  void _handleSwipe(DragEndDetails details) {
    if ((details.primaryVelocity ?? 0).abs() > 250) {
      _toggleFavorite();
    }
  }

  void _toggleFavorite() {
    if (widget.isFavorite == null) {
      setState(() => _localIsFavorite = !_localIsFavorite);
    }
    widget.onFavoriteToggle?.call();
  }
}

class _TapScaleButton extends StatefulWidget {
  const _TapScaleButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.color,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  State<_TapScaleButton> createState() => _TapScaleButtonState();
}

class _TapScaleButtonState extends State<_TapScaleButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: widget.onPressed,
        onHighlightChanged: (isHighlighted) {
          setState(() {
            _isPressed = isHighlighted;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: AnimatedScale(
            scale: _isPressed ? 0.82 : 1,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOutBack,
            child: Icon(widget.icon, color: widget.color),
          ),
        ),
      ),
    );
  }
}

class _ProductCardShimmer extends StatefulWidget {
  const _ProductCardShimmer();

  @override
  State<_ProductCardShimmer> createState() => _ProductCardShimmerState();
}

class _ProductCardShimmerState extends State<_ProductCardShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final shift = _controller.value * 2 - 1;
        final gradient = LinearGradient(
          begin: Alignment(shift - 1, 0),
          end: Alignment(shift + 1, 0),
          colors: [
            colors.surfaceContainerHighest,
            colors.surface,
            colors.surfaceContainerHighest,
          ],
        );

        return Semantics(
          label: 'Завантаження товару',
          child: ShaderMask(
            key: const Key('product-card-shimmer'),
            blendMode: BlendMode.srcATop,
            shaderCallback: gradient.createShader,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(height: 170, color: colors.surfaceContainerHighest),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 20,
                        width: 180,
                        color: colors.surfaceContainerHighest,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 14,
                        width: double.infinity,
                        color: colors.surfaceContainerHighest,
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 32,
                        width: 120,
                        color: colors.surfaceContainerHighest,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
