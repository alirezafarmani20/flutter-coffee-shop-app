# Coffee Shop App

[فارسی](README.fa.md)

## 📥 Download App

[![Download APK](https://img.shields.io/badge/Download-APK-green?style=for-the-badge&logo=android)](https://github.com/alirezafarmani20/flutter-coffee-shop-app/releases/latest/download/app-release.apk)

Download and install the latest version of Coffee Shop App.

A Flutter coffee shop application for browsing coffee, saving favorites, managing an order, and viewing in-app notifications.

## Features

- Browse coffee products, categories, and promotions.
- Search for coffee and open product details.
- Choose a product size and add it to the order.
- Add or remove products from Favorites.
- Update order quantities, choose delivery or pickup, edit the address, add a note, and select a payment method.
- View in-app notifications when a product is added or an order is placed.
- Use the bottom navigation bar to open Home, Favorites, Order, and Notifications.

## Design references

These images are the UI reference designs included with the project.

| Home | Coffee details | Order |
| --- | --- | --- |
| ![Home screen design](lib/assets/images/readmeimage/High-Fidelity%20%28%20Home%20%29.png) | ![Coffee detail design](lib/assets/images/readmeimage/High-Fidelity%20%28%20Detail%20Item%20%29.png) | ![Order screen design](lib/assets/images/readmeimage/High-Fidelity%20%28%20Order%20%29.png) |

## Built with

- Flutter and Dart
- GetX for reactive state management
- GoRouter for navigation
- Hive CE for local coffee and category data

## Getting started

Install Flutter with a Dart SDK compatible with the constraint in `pubspec.yaml`, then run:

```bash
flutter pub get
flutter run
```

Run static analysis and tests with:

```bash
flutter analyze
flutter test
```

## Build an Android APK

Create a release APK locally with:

```bash
flutter build apk --release
```

The APK is generated at `build/app/outputs/flutter-apk/app-release.apk`. Build outputs are ignored by Git and are not committed to the repository or attached to GitHub Releases.

## Project structure

```text
lib/
  controllers/  App state and data management
  models/       Coffee, category, order, and notification models
  routes/       App navigation
  themes/       App theme
  views/
    screens/    Main app screens
    widgets/    Reusable UI components
  assets/
    icons/      SVG icons
    images/     Coffee images and UI reference designs
test/           Widget and controller tests
```

## Data behavior

Coffee and category data are stored locally with Hive. Cart items, favorites, and in-app notification history are kept in memory and are cleared when the app restarts. Notifications are shown inside the app; system push notifications are not configured.
