import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/product.dart';

class WishlistProvider extends ChangeNotifier {
  static const String _boxName = 'wishlist_box';
  List<Product> _wishlistItems = [];

  List<Product> get wishlistItems => _wishlistItems;

  WishlistProvider() {
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    final box = await Hive.openBox(_boxName);
    final data = box.values.toList();
    _wishlistItems = data.map((item) {
      return Product.fromJson(Map<String, dynamic>.from(jsonDecode(item)));
    }).toList();
    notifyListeners();
  }

  bool isWishlisted(String productId) {
    return _wishlistItems.any((item) => item.id == productId);
  }

  Future<void> toggleWishlist(Product product) async {
    final box = await Hive.openBox(_boxName);
    
    if (isWishlisted(product.id)) {
      // Remove
      _wishlistItems.removeWhere((item) => item.id == product.id);
      await box.delete(product.id);
    } else {
      // Add
      _wishlistItems.add(product);
      await box.put(product.id, jsonEncode(product.toJson()));
    }
    notifyListeners();
  }
}
