# E-Commerce App

A modern and responsive E-Commerce application built with Flutter. 

## Features
- **Product Catalog**: Browse products with categories, searching, and sorting capabilities (Newest, Lowest Price, Highest Price).
- **Product Details**: View detailed information about products.
- **Shopping Cart**: Add products to the cart, update quantities, and view the total payment in real-time.
- **Checkout Process**: Seamless checkout process with address input and automated order creation.
- **Order History**: Track your past orders and view their detailed status.
- **Wishlist**: Save favorite products for later.
- **User Profile**: Manage user details and securely log out.
- **Dark Mode**: Integrated dark/light theme support (defaults to Dark Mode on first run).
- **Local Notifications**: Receive local updates and alerts.

## Tech Stack
- **Framework**: Flutter
- **State Management**: Provider (`ChangeNotifierProvider` for Cart, Order, Product, Theme, Wishlist, and Auth).
- **Local Storage**: Hive & SharedPreferences.
- **Architecture**: MVC/MVVM-inspired layered architecture (UI, Data, Providers, Services).

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version recommended)
- Android Studio / VS Code with Flutter extension
- Android Emulator or a physical device

### Installation
1. Ensure you are in the project root directory.
2. Install the required dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### Building for Production (APK)
To generate a release APK for Android, run:
```bash
flutter build apk
```
The generated APK will be available at `build/app/outputs/flutter-apk/app-release.apk`.

## Project Structure
- `lib/core/` : Core constants, themes, and utility functions.
- `lib/data/` : Models, API services, and Providers for state management.
- `lib/ui/` : Screens and widgets organized by feature (Auth, Cart, Home, Order, Product, Profile, Wishlist).
- `main.dart` : Entry point of the application.
