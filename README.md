# 🍽️ Crave Rush

A premium, minimalist food ordering app built with **Flutter**, designed to demonstrate production-grade architecture and intermediate-to-advanced Flutter concepts through a real, polished UI — not a boilerplate counter app.

> Built as a hands-on learning project to master state management, navigation architecture, and modern UI composition in Flutter.

---

## ✨ Features

- **Sleek, editorial-style UI** — soft shadows, generous whitespace, rounded corners, and a warm minimalist color palette
- **Category filtering** with animated, scrollable `Chip` selectors
- **Product details** with a dynamic, responsive layout (`Row`, `Column`, `Spacer`)
- **Persistent bottom navigation** that preserves scroll position and filter state across tabs
- **Global cart state** powered by the `provider` package
- **Interactive feedback** — stylish `SnackBar` confirmations and custom `AlertDialog` prompts
- **Quantity management** — increment/decrement items directly from the cart

---

## 📱 Screens

| Home | Product Details | Cart |
|------|------------------|------|
| Browse dishes by category with a searchable, filterable grid | View full dish info, adjust quantity, and add to cart | Manage cart items, update quantities, and check out |

---

## 🏗️ Architecture

This project follows a **layered, production-style architecture** — deliberately avoiding the common beginner pitfall of cramming all logic into `main.dart`.

\`\`\`
lib/
├── main.dart                    # Composition root — app entry point
├── models/                      # Plain data classes (no Flutter dependencies)
│   ├── product.dart
│   └── cart_item.dart
├── data/
│   └── dummy_data.dart          # Mock data source (swappable for a real API)
├── providers/
│   └── cart_provider.dart       # Global state via ChangeNotifier
├── utilities/
│   └── app_theme.dart           # Centralized design tokens & ThemeData
├── widgets/
│   └── product_card.dart        # Reusable, composable UI components
└── screens/
    ├── main_wrapper.dart        # Root navigation shell (IndexedStack + BottomNavigationBar)
    ├── home_screen.dart
    ├── details_screen.dart
    └── cart_screen.dart
\`\`\`

**Design principles applied:**

- **Separation of concerns** — data, state, theming, and UI each live in their own layer and depend only on the layer(s) beneath them
- **Single source of truth** — `CartProvider` is the only place cart state can be mutated; all reads flow from it
- **Derived state, not duplicated state** — values like cart total and item count are computed live from a single `Map`, never cached or manually synced
- **Encapsulation** — private fields with controlled public methods ensure no UI code can silently mutate state without notifying listeners

---

## 🧠 Core Concepts Demonstrated

| Concept | Where |
|---|---|
| `Provider` + `ChangeNotifier` | Global cart state management |
| `context.watch` vs `context.read` | Reactive rebuilds vs. one-off actions |
| `IndexedStack` | Preserving tab state across navigation |
| `Navigator.push` / `pop` | Screen-to-screen navigation |
| `Chip` / `ChoiceChip` | Category filtering UI |
| `Spacer` + `Flex` (`Row`/`Column`) | Responsive detail screen layout |
| `ListTile` | Clean, structured cart row UI |
| `SnackBar` | Add-to-cart confirmation feedback |
| `AlertDialog` | Delete confirmation flow |
| `InheritedWidget` (conceptual foundation) | Underpins both `Theme` and `Provider` |

---

## 🛠️ Tech Stack

- **Flutter** (Dart)
- **[provider](https://pub.dev/packages/provider)** — state management
- **[google_fonts](https://pub.dev/packages/google_fonts)** — typography

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured
- An emulator/simulator or physical device

### Installation

\`\`\`bash
# Clone the repository
git clone https://github.com/<your-username>/crave_rush.git
cd crave_rush

# Install dependencies
flutter pub get

# Run the app
flutter run
\`\`\`

---

## 📂 Project Status

This is an actively developed **learning/portfolio project**. Data is currently mocked locally (`data/dummy_data.dart`) — the architecture is intentionally structured so a real backend/API integration would only require changes to the data layer, with no changes needed elsewhere.

**Planned next steps:**
- Persist cart state locally (e.g., `shared_preferences` or `hive`)
- Connect to a real product API
- Add search functionality
- Add order checkout flow

---

## 📄 License

This project is open source and available for learning purposes.

---

<p align="center">Built with 💙 and Flutter</p>
