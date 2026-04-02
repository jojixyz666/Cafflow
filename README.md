# Cafflow

[![Flutter](https://img.shields.io/badge/Flutter-3.41.6-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11.4-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Material 3](https://img.shields.io/badge/Material-3-757575?logo=materialdesign&logoColor=white)](https://m3.material.io)
[![License](https://img.shields.io/badge/License-Open%20Source-2EA44F)](#-open-source)

📱 Cafflow is a Flutter-based mobile POS (Point of Sale) prototype for The Fluid Merchant.

## 🧰 Tools & Versions

| Tool | Version | Purpose |
| --- | --- | --- |
| Flutter SDK | 3.41.6 (stable) | Main framework for cross-platform app development |
| Dart SDK | 3.11.4 | Core programming language for the app |
| Flutter DevTools | 2.54.2 | Debugging and performance inspection |
| Material Design | Material 3 | UI design system and component foundation |
| App Version | 1.0.0+1 | Current app release/build identifier |

### Main Packages

| Package | Version | Purpose |
| --- | --- | --- |
| google_fonts | 6.3.3 | Typography customization for UI consistency |
| cupertino_icons | 1.0.9 | iOS-style icon set support |
| flutter_lints (dev) | 6.0.0 | Static analysis and code quality rules |

## ✨ Overview

Cafflow is designed to help cafe and small retail teams manage daily operations faster from a single mobile app.

Core value of the app:
- 🧾 Record and process sales transactions
- 📦 Monitor inventory and stock conditions
- 📊 View performance reports and top products
- ⚙️ Manage business settings in one place

## 🎯 Kegunaan Aplikasi

Aplikasi ini berguna untuk operasional bisnis harian, terutama untuk:
- Kasir: mempercepat proses input pesanan dan checkout
- Owner/Manager: memantau performa penjualan melalui dashboard dan reports
- Tim Operasional: mengecek ketersediaan stok produk secara cepat

Dengan struktur fitur ini, Cafflow cocok sebagai fondasi aplikasi POS yang nantinya bisa diintegrasikan dengan Firebase/backend production.

## 🧩 Fitur yang Sudah Tersedia

The app currently includes end-to-end UI flows for:
- Login
- Dashboard
- Sales (transaction screen)
- Inventory
- Reports
- Settings

## 🔐 Demo Login (Temporary)

This project uses hardcoded credentials for temporary auth before Firebase integration.

- Username: merchant@business.com
- Password: mypassword123

Location:
- lib/pages/login_page.dart

## 🛠️ Tech Stack

- Flutter (Material 3)
- Dart
- google_fonts

## 🗂️ Current Project Structure

lib/
- main.dart
- models/
	- dashboard_data.dart
	- inventory_data.dart
	- login_credentials.dart
	- sales_data.dart
- pages/
	- login_page.dart
	- dashboard_page.dart
	- sales_page.dart
	- inventory_page.dart
	- reports_page.dart
	- settings_page.dart
- widgets/
	- dashboard_bottom_nav.dart
	- login_background_blobs.dart

## ▶️ Run Locally

1. Install dependencies:
	 - flutter pub get
2. Run app:
	 - flutter run

Optional checks:
- flutter analyze --no-pub
- flutter test --no-pub

## 📌 Progress Tracking

### Done

- [x] Login UI implemented
- [x] Temporary hardcoded auth implemented
- [x] Dashboard UI implemented
- [x] Sales page UI implemented (product grid + cart summary)
- [x] Inventory page UI implemented (search + categories + stock states)
- [x] Reports page UI implemented (summary cards + category performance)
- [x] Settings page UI implemented
- [x] Bottom navigation integrated across all major pages
- [x] Navigation flows tested with widget tests
- [x] Analyzer clean and tests passing

### Not Done Yet

- [ ] Firebase Authentication integration
- [ ] Real backend/API integration for products, transactions, reports
- [ ] Persistent state (cart, settings, dark mode)
- [ ] User management logic in Settings
- [ ] Receipt customization logic
- [ ] Notification settings logic
- [ ] Logout flow with real session invalidation
- [ ] Checkout and payment flow (real process)
- [ ] Reports based on live transaction data
- [ ] Unit tests for models and business logic

### Next Recommended Steps

1. Replace hardcoded login with Firebase Auth.
2. Connect product and transaction data to backend/Firebase.
3. Implement checkout flow and transaction persistence.
4. Add report aggregation from stored transactions.
5. Add state management (Provider/Riverpod/BLoC) for scalability.

## 🌍 Open Source

Cafflow is open-source friendly and intended to be collaboratively improved.

Open source notes:
- 🤝 Contributions are welcome for UI improvements, architecture, and feature completion.
- 📄 A dedicated LICENSE file has not been added yet.
- ✅ Recommended next step: add a license (for example MIT) before public distribution.

## 📝 Notes

- On Windows, Flutter plugin builds may require Developer Mode for symlink support.
- If `flutter pub get` fails with symlink warnings, enable Developer Mode in Windows settings.
