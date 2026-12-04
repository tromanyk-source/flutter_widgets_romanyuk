# Архітектура застосунку

## Компоненти

```mermaid
flowchart TD
  App[WidgetsLabApp] --> Scope[AppStateScope]
  Scope --> Material[MaterialApp]
  Material --> Home[HomeScreen]
  Home --> Pages[IndexedStack]
  Pages --> Profile[ProfileScreen]
  Pages --> Products[ProductsScreen]
  Pages --> Showcase[ShowcaseScreen]
  Products --> Card[ProductCard]
  Showcase --> Card
  Card --> Image[ProductImage]
  Scope --> State[AppState]
  State -. сповіщення про зміни .-> Scope
  Profile --> State
  Products --> State
  Showcase --> State
```

`WidgetsLabApp` створює один `AppState` для життєвого циклу застосунку та
звільняє його під час dispose. `AppStateScope` надає його нащадкам через
`InheritedNotifier`; екрани отримують стан через `AppStateScope.of(context)`.
Локальний стан, який не потрібен іншим екранам (наприклад, вибраний стиль
кнопки чи збільшення зображення), залишається у відповідних віджетах.

## Дерево віджетів

```text
WidgetsLabApp
└── AppStateScope
    └── MaterialApp
        └── HomeScreen
            ├── Scaffold / AppBar
            ├── IndexedStack
            │   ├── HomeOverview
            │   ├── ProfileScreen -> ProfileWidget
            │   ├── ProductsScreen -> ProductCard -> ProductImage
            │   └── ShowcaseScreen -> ProfileWidget, ProductCard, CustomButton,
            │                         AnimatedCounter
            └── NavigationBar
```

## Потік даних

```mermaid
sequenceDiagram
  participant U as Користувач
  participant W as ProductCard
  participant S as AppState
  participant I as AppStateScope
  participant P as Екрани
  U->>W: натискає обране або кошик
  W->>S: викликає дію через callback
  S->>S: оновлює колекцію та викликає notifyListeners()
  S-->>I: сповіщення
  I-->>P: перебудова залежних віджетів
```

## Контракт локального стану

`AppState` — тимчасове джерело даних у пам'яті, не мережевий API:

- `currentUser` зберігає активну модель `User`;
- `favoriteProducts` повертає незмінний список; `toggleFavorite(product)`
  додає або видаляє товар за його `id`;
- `cartQuantities` — незмінне відображення `id` товару на його кількість;
- `cartItemsCount` рахує всі одиниці товарів;
- `addToCart(product)` збільшує кількість, `removeFromCart(product)` зменшує її
  та кидає `StateError`, якщо такого товару немає, а `clearCart()` очищає кошик.

Товари й користувач на цьому етапі беруться з `AppConstants`. Стан зникає після
завершення застосунку; підключення сервера або збереження на пристрої не входить
до поточного етапу. `ProductImage` показує локальний файл з `assets/images/`,
якщо він заданий у товарі; для демонстраційних товарів без файлу використовується
векторна ілюстрація.
