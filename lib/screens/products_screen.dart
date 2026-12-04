import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  int _cartItemCount = 0;
  int _favoriteChanges = 0;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: AppConstants.sampleProducts.length + 1,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return _buildSummary(context);
        }

        final product = AppConstants.sampleProducts[index - 1];
        return ProductCard(
          product: product,
          onFavoriteToggle: () {
            setState(() {
              _favoriteChanges++;
            });
          },
          onAddToCart: () {
            setState(() {
              _cartItemCount++;
            });
          },
        );
      },
    );
  }

  Widget _buildSummary(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 20,
          runSpacing: 8,
          children: [
            Text(
              'У кошику: $_cartItemCount',
              style: theme.textTheme.titleMedium,
            ),
            Text(
              'Змін в обраному: $_favoriteChanges',
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
