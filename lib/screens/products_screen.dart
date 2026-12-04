import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state_scope.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 1000
            ? 3
            : constraints.maxWidth >= 650
            ? 2
            : 1;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1220),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Знайди щось для себе',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Добірка простих речей для дому та щоденних справ.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        _CatalogSummary(
                          cartItemsCount: appState.cartItemsCount,
                          favoriteCount: appState.favoriteProducts.length,
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final product = AppConstants.sampleProducts[index];
                      return ProductCard(
                        product: product,
                        isFavorite: appState.isFavorite(product),
                        onFavoriteToggle: () =>
                            appState.toggleFavorite(product),
                        onAddToCart: () => appState.addToCart(product),
                      );
                    }, childCount: AppConstants.sampleProducts.length),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisExtent: 376,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                    ),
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

class _CatalogSummary extends StatelessWidget {
  const _CatalogSummary({
    required this.cartItemsCount,
    required this.favoriteCount,
  });

  final int cartItemsCount;
  final int favoriteCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Wrap(
          spacing: 28,
          runSpacing: 12,
          children: [
            _SummaryItem(
              icon: Icons.shopping_bag_outlined,
              label: 'У кошику: $cartItemsCount',
            ),
            _SummaryItem(
              icon: Icons.favorite_border_rounded,
              label: 'В обраному: $favoriteCount',
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 19, color: colors.primary),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}
