import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/screens/products_screen.dart';
import 'package:flutter_widgets_romanyuk/screens/profile_screen.dart';
import 'package:flutter_widgets_romanyuk/screens/showcase_screen.dart';
import 'package:flutter_widgets_romanyuk/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    const _HomeOverview(),
    const ProfileScreen(),
    const ProductsScreen(),
    const ShowcaseScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.navigationTitles[_selectedIndex]),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Головна',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профіль',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Товари',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
            label: 'Віджети',
          ),
        ],
      ),
    );
  }
}

class _HomeOverview extends StatelessWidget {
  const _HomeOverview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final previewProducts = AppConstants.sampleProducts.take(2);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Вітаю у ${AppConstants.appName}!',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Цей застосунок — основа практичної роботи про Flutter-віджети.',
          style: theme.textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('План роботи', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                const Text(
                  'Поступово додаватиму власні віджети, анімації, '
                  'керування станом і тести.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text('Приклади товарів', style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        for (final product in previewProducts)
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.widgets_outlined)),
              title: Text(product.name),
              subtitle: Text(product.description),
              trailing: Text('\$${product.price.toStringAsFixed(2)}'),
            ),
          ),
      ],
    );
  }
}
