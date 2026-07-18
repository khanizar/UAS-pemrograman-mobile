import 'package:flutter/foundation.dart';

class ApiConstants {
  // Gunakan localhost untuk Web, dan 10.0.2.2 untuk Android Emulator
  static String get baseUrl {
    if (kIsWeb) {
      return 'https://api-tb-f2wk.onrender.com/api';
    } else {
      return 'https://api-tb-f2wk.onrender.com/api';
    }
  }
  
  static String get register => '$baseUrl/auth/register';
  static String get login => '$baseUrl/auth/login';
  static String get profile => '$baseUrl/auth/profile';
  static String get logout => '$baseUrl/auth/logout';
  
  static String get products => '$baseUrl/products';
  static String get categories => '$baseUrl/categories';
  static String get cart => '$baseUrl/cart';
  static String get orders => '$baseUrl/orders';
}
