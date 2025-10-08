# Water Delivery Service App (Flutter)

This project demonstrates a small yet comprehensive Flutter app for a water delivery service. It implements 10 learning tasks covering project structure, basic widgets, stateful interactions, navigation, UI refactoring, hybrid Material/Cupertino UI, third‑party packages, and documentation.

## Project Structure

```
lib/
  main.dart                      # App shell with Drawer + BottomNavigationBar
  models/                        # Data models (e.g., product, order)
  services/                      # Service layer (API, persistence)
  views/                         # Screens/pages
    home_view.dart              
    products_view.dart          # Uses flutter_staggered_grid_view
    cart_view.dart
    orders_view.dart            # Hybrid Material + Cupertino example
    profile_view.dart
    hello_stateless.dart        # Task 2
    hello_stateful.dart         # Task 3
  widgets/                       # Reusable UI widgets
    custom_button.dart          # Reusable button used across screens
    primary_button.dart
```

### Why this structure?
- **Separation of concerns**: UI (views/widgets) is separated from data (models) and logic (services) to keep code maintainable and testable.
- **Reusability**: Common UI lives in `widgets/`, enabling consistent styling and faster iteration.
- **Scalability**: New features map cleanly to new view files and/or services without touching unrelated code.

## Widget Tree Overview (Main Shell)

```
MaterialApp
└── Scaffold (MainShell)
    ├── AppBar
    ├── Drawer
    │   ├── DrawerHeader
    │   ├── ListTile (Hello Stateless)
    │   └── ListTile (Hello Stateful)
    ├── Body (Indexed by BottomNavigationBar)
    │   ├── HomeView
    │   │   └── QuickOrderCard
    │   │       └── CustomButton
    │   └── ProductsView
    │       └── MasonryGridView (from flutter_staggered_grid_view)
    └── BottomNavigationBar (Home, Products)
```

### Refactor Example
`HomeView` originally contained a long inline card UI. It was refactored into a reusable `QuickOrderCard` widget to:
- Improve readability of `HomeView`.
- Make the card reusable and testable in isolation.

## Implemented Tasks
1) Project folders arranged into `models`, `views`, `widgets`, `services`.
2) Hello World using only a `StatelessWidget`: `views/hello_stateless.dart`.
3) Converted to `StatefulWidget` with counter: `views/hello_stateful.dart`.
4) Custom reusable button: `widgets/custom_button.dart` used in multiple screens (e.g., `HomeView`).
5) Material + Cupertino in same screen: `views/orders_view.dart`.
6) Two pages with navigation: `main.dart` uses `BottomNavigationBar` (Home, Products) and a Drawer for Hello pages.
7) Widget tree diagram above with hierarchy explanation.
8) Long widget refactored into `QuickOrderCard`.
9) Third‑party package: `flutter_staggered_grid_view` in `ProductsView`.
10) This README documents structure and rationale.

## Getting Started

1) Install Flutter SDK and run:
```
flutter pub get
flutter run
```

2) Switch between tabs (Home, Products) using the bottom navigation.
3) Open the Drawer to see the Hello Stateless/Stateful examples.

## Notes
- The code targets Material by default and demonstrates Cupertino components inside `OrdersHybridView`.
