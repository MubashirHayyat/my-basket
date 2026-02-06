# Responsive Design Usage Guide

This app uses `flutter_screenutil` for responsive design across all devices.

## Quick Start

The responsive system is initialized in `main.dart` using `ScreenUtilInit` with design size 375x812 (iPhone 11 Pro).

## Usage Examples

### 1. Using Responsive Utility Class

```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/responsive.dart';

// Responsive width
Container(width: Responsive.width(100))

// Responsive height  
Container(height: Responsive.height(50))

// Responsive font size
Text('Hello', style: TextStyle(fontSize: Responsive.fontSize(16)))

// Responsive spacing
SizedBox(width: Responsive.spacing(16))

// Responsive border radius
BorderRadius.circular(Responsive.radius(12))

// Device-aware padding
Padding(padding: EdgeInsets.all(Responsive.getPadding(context)))

// Responsive grid columns
crossAxisCount: Responsive.getProductsPerRow(context)
```

### 2. Using Responsive Widgets

```dart
import '../widgets/responsive_widgets.dart';

// Responsive padding
ResponsivePadding(
  all: 16, // or use horizontal, vertical, top, bottom, left, right
  child: YourWidget(),
)

// Responsive sized box
ResponsiveSizedBox(
  width: 100,
  height: 50,
  child: YourWidget(),
)

// Responsive text
ResponsiveText(
  'Hello World',
  style: TextStyle(fontSize: 16),
)

// Responsive container
ResponsiveContainer(
  width: 200,
  height: 100,
  borderRadius: 12,
  padding: EdgeInsets.all(16),
  child: YourWidget(),
)
```

### 3. Direct ScreenUtil Usage

```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Width: .w
Container(width: 100.w)

// Height: .h
Container(height: 50.h)

// Font size: .sp
Text('Hello', style: TextStyle(fontSize: 16.sp))

// Border radius: .r
BorderRadius.circular(12.r)
```

## Device Breakpoints

- **Mobile**: < 600px width (2 columns)
- **Large Phone**: 600-900px width (3 columns)
- **Tablet**: 900-1200px width (3 columns)
- **Desktop**: >= 1200px width (4 columns)

## Best Practices

1. Always use responsive units (.w, .h, .sp, .r) instead of fixed pixels
2. Use `Responsive.getPadding(context)` for device-aware padding
3. Use `Responsive.getProductsPerRow(context)` for grid layouts
4. Test on multiple screen sizes during development
5. Use `ResponsivePadding` and `ResponsiveSizedBox` widgets for consistency

