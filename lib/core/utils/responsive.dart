import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_constants.dart';

/// Responsive utility class using flutter_screenutil
/// 
/// Usage examples:
/// - Responsive.width(100) - responsive width
/// - Responsive.height(50) - responsive height  
/// - Responsive.fontSize(16) - responsive font size
/// - Responsive.spacing(16) - responsive spacing
/// - Responsive.getPadding(context) - device-aware padding
/// - Responsive.getProductsPerRow(context) - responsive grid columns
class Responsive {
  Responsive._();

  /// Check if screen is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;
  }

  /// Check if screen is large phone
  static bool isLargePhone(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppConstants.mobileBreakpoint &&
        width < AppConstants.tabletBreakpoint;
  }

  /// Check if screen is tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppConstants.tabletBreakpoint &&
        width < AppConstants.desktopBreakpoint;
  }

  /// Check if screen is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppConstants.desktopBreakpoint;
  }

  /// Get products per row based on screen size
  static int getProductsPerRow(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < AppConstants.mobileBreakpoint) {
      return AppConstants.productsPerRowMobile; // 2 columns
    } else if (width < AppConstants.tabletBreakpoint) {
      return 3; // 3 columns for large phones
    } else if (width < AppConstants.desktopBreakpoint) {
      return AppConstants.productsPerRowTablet; // 3 columns for tablets
    } else {
      return AppConstants.productsPerRowDesktop; // 4 columns for desktop
    }
  }

  /// Get responsive padding using ScreenUtil
  static double getPadding(BuildContext context) {
    if (isMobile(context)) {
      return 16.w;
    } else if (isLargePhone(context)) {
      return 20.w;
    } else if (isTablet(context)) {
      return 24.w;
    } else {
      return 32.w;
    }
  }

  /// Get responsive font scale
  static double getFontScale(BuildContext context) {
    if (isMobile(context)) {
      return 1.0;
    } else if (isLargePhone(context)) {
      return 1.1;
    } else if (isTablet(context)) {
      return 1.2;
    } else {
      return 1.3;
    }
  }

  /// Get responsive width
  static double width(double width) => width.w;

  /// Get responsive height
  static double height(double height) => height.h;

  /// Get responsive font size
  static double fontSize(double size) => size.sp;

  /// Get responsive radius
  static double radius(double radius) => radius.r;

  /// Get responsive spacing
  static double spacing(double spacing) => spacing.w;
}
