/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'MyBasket';
  static const String appTagline = 'Reusable Products Marketplace';

  // API/Data
  static const String productsDataPath = 'assets/data/products.json';
  static const String categoriesDataPath = 'assets/data/categories.json';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double productCardAspectRatio = 0.75;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);

  // Grid Layout
  static const int productsPerRowMobile = 2;
  static const int productsPerRowTablet = 3;
  static const int productsPerRowDesktop = 4;

  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;
}
