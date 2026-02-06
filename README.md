# MyBasket

**MyBasket - A Reusable Products Marketplace Demo MVP**

A modern Flutter e-commerce application showcasing a marketplace for reusable and eco-friendly products. Built with clean architecture principles and featuring a beautiful, responsive UI with dark mode support.

## 📱 About

MyBasket is a demo marketplace application that allows users to browse, search, and purchase reusable products across various categories. The app demonstrates best practices in Flutter development with a focus on clean architecture, state management, and responsive design.

## ✨ Features

### Core Features
- 🏠 **Home Screen** - Browse featured products and categories
- 🔍 **Search** - Search products by name, tags, or description
- ❤️ **Favorites** - Save your favorite products for quick access
- 🛒 **Shopping Cart** - Add products to cart and manage items
- 👤 **User Profile** - Manage account settings and preferences
- 🌓 **Dark Mode** - Beautiful light and dark themes
- 📱 **Responsive Design** - Optimized for mobile, tablet, and desktop

### Product Features
- 📦 **Product Categories** - Browse by Drinkware, Bags & Accessories, Food Storage, Personal Care, Home & Cleaning, and Kitchenware
- 🏷️ **Product Details** - View detailed product information including:
  - Product images
  - Pricing and availability
  - Eco-score ratings
  - Material information
  - Seller details
  - Ratings and reviews
- 🎯 **Category Filtering** - Filter products by category
- ⭐ **Product Ratings** - View product ratings and review counts

### User Features
- 🔐 **Authentication** - Login and signup functionality
- 👥 **Seller Profiles** - View seller information and their products
- 💾 **Local Data Storage** - Products and categories loaded from local JSON files

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/              # Core functionality and utilities
│   ├── constants/     # App-wide constants
│   ├── errors/        # Error handling
│   ├── theme/         # App theming (light/dark)
│   └── utils/         # Utility functions and helpers
├── data/              # Data layer
│   ├── datasources/   # Data sources (local JSON)
│   ├── models/        # Data models
│   └── repositories/  # Repository implementations
├── domain/            # Business logic layer
│   ├── entities/      # Domain entities
│   ├── repositories/  # Repository interfaces
│   └── usecases/      # Business logic use cases
└── presentation/      # UI layer
    ├── providers/     # Riverpod state providers
    ├── screens/       # App screens
    ├── viewmodels/    # View models
    └── widgets/       # Reusable widgets
```

### Architecture Layers

1. **Presentation Layer** (`lib/presentation/`)
   - UI components, screens, and widgets
   - State management using Riverpod
   - View models for business logic

2. **Domain Layer** (`lib/domain/`)
   - Business entities and use cases
   - Repository interfaces
   - Core business logic

3. **Data Layer** (`lib/data/`)
   - Data sources (local JSON files)
   - Data models and DTOs
   - Repository implementations

## 🛠️ Tech Stack

### State Management
- **flutter_riverpod** (^2.6.1) - Modern state management solution

### UI & Design
- **flutter_screenutil** (^5.9.0) - Responsive design utilities
- **shimmer** (^3.0.0) - Loading shimmer effects
- **cached_network_image** (^3.4.1) - Efficient image loading and caching

### Utilities
- **equatable** (^2.0.5) - Value equality comparison
- **dartz** (^0.10.1) - Functional programming utilities

### Development
- **Flutter SDK** ^3.9.2
- **flutter_lints** (^5.0.0) - Linting rules

## 📁 Project Structure

```
my_basket/
├── android/           # Android platform files
├── ios/               # iOS platform files
├── lib/               # Main application code
│   ├── core/          # Core utilities and constants
│   ├── data/          # Data layer
│   ├── domain/        # Domain layer
│   ├── presentation/  # UI layer
│   └── main.dart      # App entry point
├── assets/            # Assets and data files
│   ├── data/          # JSON data files
│   │   ├── products.json
│   │   └── categories.json
│   └── images/        # Image assets
├── test/              # Test files
├── pubspec.yaml       # Dependencies and configuration
└── README.md          # This file
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (^3.9.2 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd my_basket
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: Latest stable
- No additional configuration required

#### iOS
- Minimum iOS version: 12.0
- Run `pod install` in the `ios/` directory if needed:
  ```bash
  cd ios
  pod install
  cd ..
  ```

## 📱 Screens

The app includes the following screens:

1. **Splash Screen** - App initialization
2. **Login Screen** - User authentication
3. **Signup Screen** - New user registration
4. **Home Screen** - Featured products and categories
5. **Search Screen** - Product search functionality
6. **Favorites Screen** - Saved favorite products
7. **Cart Screen** - Shopping cart management
8. **Profile Screen** - User profile and settings
9. **Product Detail Screen** - Detailed product view
10. **Products List Screen** - Category-based product listing
11. **Seller Profile Screen** - Seller information

## 🎨 Design Features

### Responsive Design
- **Mobile**: 2 columns product grid (< 600px)
- **Tablet**: 3 columns product grid (600-1200px)
- **Desktop**: 4 columns product grid (≥ 1200px)
- Design size: 375x812 (iPhone 11 Pro)

### Theming
- Light theme with modern Material Design
- Dark theme for comfortable viewing
- Theme toggle in profile settings
- Consistent color scheme throughout

### UI Components
- Beautiful bottom navigation bar
- Product cards with images and ratings
- Category chips for filtering
- Shimmer loading effects
- Responsive widgets and utilities

## 📊 Data Structure

### Products
Products are stored in `assets/data/products.json` and include:
- Product ID, name, description
- Price and stock information
- Category and seller details
- Eco-score and material information
- Ratings and reviews
- Image URLs and tags

### Categories
Categories are stored in `assets/data/categories.json` and include:
- Category ID, name, description
- Icon identifiers
- Product counts

## 🔧 Configuration

### App Constants
Key constants are defined in `lib/core/constants/app_constants.dart`:
- App name and tagline
- Data file paths
- UI constants (padding, border radius, etc.)
- Animation durations
- Grid layout configurations
- Device breakpoints

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📝 Development Guidelines

### Code Style
- Follow Flutter/Dart style guidelines
- Use `flutter_lints` for code quality
- Maintain clean architecture principles

### State Management
- Use Riverpod providers for state management
- Keep business logic in use cases
- Separate UI logic from business logic

### Responsive Design
- Use `flutter_screenutil` for responsive sizing
- Follow breakpoint guidelines
- Test on multiple screen sizes

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is published to 'none' and is available for educational and demonstration purposes.

## 👨‍💻 Author

Built as a demo MVP showcasing Flutter best practices and clean architecture.

## 🔮 Future Enhancements

Potential features for future development:
- Backend API integration
- User authentication with Firebase
- Payment integration
- Push notifications
- Product reviews and ratings system
- Order tracking
- Wishlist functionality
- Social sharing
- Advanced search filters
- Product recommendations

## 📞 Support

For issues, questions, or contributions, please open an issue in the repository.

---

**Note**: This is a demo MVP application. For production use, additional features like backend integration, authentication, payment processing, and security measures would need to be implemented.
