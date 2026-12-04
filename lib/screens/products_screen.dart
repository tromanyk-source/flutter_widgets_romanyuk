import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state_scope.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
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
          isFavorite: appState.isFavorite(product),
          onFavoriteToggle: () => appState.toggleFavorite(product),
          onAddToCart: () => appState.addToCart(product),
        );
      },
    );
  }

  Widget _buildSummary(BuildContext context) {
    final appState = AppStateScope.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 20,
          runSpacing: 8,
          children: [
            Text(
              'У кошику: ${appState.cartItemsCount}',
              style: theme.textTheme.titleMedium,
            ),
            Text(
              'В обраному: ${appState.favoriteProducts.length}',
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
