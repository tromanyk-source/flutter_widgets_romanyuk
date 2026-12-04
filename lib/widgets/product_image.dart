import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/models/product.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_artwork.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final imageAsset = product.imageAsset;
    final imageUrl = product.imageUrl;
    final backgroundColor = Theme.of(context).colorScheme.surfaceContainerHigh;

    if (imageAsset != null) {
      return ColoredBox(
        key: Key('product-image-${product.id}'),
        color: backgroundColor,
        child: Image.asset(imageAsset, fit: BoxFit.contain),
      );
    }

    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            ProductArtwork(product: product),
      );
    }

    return ProductArtwork(product: product);
  }
}
