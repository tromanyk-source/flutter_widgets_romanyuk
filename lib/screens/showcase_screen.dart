import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';
import 'package:flutter_widgets_romanyuk/utils/app_state_scope.dart';
import 'package:flutter_widgets_romanyuk/widgets/animated_counter.dart';
import 'package:flutter_widgets_romanyuk/widgets/custom_button.dart';
import 'package:flutter_widgets_romanyuk/widgets/product_card.dart';
import 'package:flutter_widgets_romanyuk/widgets/profile_widget.dart';

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  bool _isCompact = false;
  bool _isLoading = false;
  bool _isProductLoading = false;
  CustomButtonStyle _buttonStyle = CustomButtonStyle.primary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final product = AppConstants.sampleProducts.first;
    final user = appState.currentUser ?? AppConstants.sampleUser;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Бібліотека компонентів',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Змінюй параметри та дивись, як вони впливають на віджети.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Обране: ${appState.favoriteProducts.length} · '
              'Кошик: ${appState.cartItemsCount}',
              key: const Key('shared-state-summary'),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Text('Профіль', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            ProfileWidget(
              user: user,
              isCompact: _isCompact,
              onEditPressed: () =>
                  _showMessage('Натиснуто редагування профілю'),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Компактний вигляд'),
              value: _isCompact,
              onChanged: (value) => setState(() => _isCompact = value),
            ),
            const Divider(height: 32),
            Text('Власна кнопка', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            DropdownButtonFormField<CustomButtonStyle>(
              initialValue: _buttonStyle,
              decoration: const InputDecoration(
                labelText: 'Стиль кнопки',
                border: OutlineInputBorder(),
              ),
              items: CustomButtonStyle.values
                  .map(
                    (style) => DropdownMenuItem(
                      value: style,
                      child: Text(_styleLabel(style)),
                    ),
                  )
                  .toList(),
              onChanged: (style) {
                if (style != null) {
                  setState(() => _buttonStyle = style);
                }
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Показати завантаження'),
              value: _isLoading,
              onChanged: (value) => setState(() => _isLoading = value),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomButton(
                text: 'Продовжити',
                style: _buttonStyle,
                icon: const Icon(Icons.arrow_forward),
                isLoading: _isLoading,
                onPressed: () => _showMessage('Кнопка працює'),
              ),
            ),
            const Divider(height: 32),
            Text('Анімований лічильник', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            const AnimatedCounter(
              initialValue: 2,
              maxValue: 5,
              animationDuration: Duration(milliseconds: 350),
            ),
            const SizedBox(height: 24),
            Text('Картка товару', style: theme.textTheme.titleLarge),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Показати shimmer-завантаження'),
              value: _isProductLoading,
              onChanged: (value) => setState(() => _isProductLoading = value),
            ),
            ProductCard(
              product: product,
              isFavorite: appState.isFavorite(product),
              isLoading: _isProductLoading,
              onFavoriteToggle: () {
                appState.toggleFavorite(product);
                _showMessage('Стан обраного змінено');
              },
              onAddToCart: () {
                appState.addToCart(product);
                _showMessage('Товар додано в кошик');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String _styleLabel(CustomButtonStyle style) => switch (style) {
    CustomButtonStyle.primary => 'Основний',
    CustomButtonStyle.secondary => 'Другорядний',
    CustomButtonStyle.danger => 'Небезпечна дія',
    CustomButtonStyle.outline => 'Контурний',
  };
}
