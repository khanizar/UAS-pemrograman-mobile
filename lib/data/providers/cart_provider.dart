import 'dart:convert';
import 'package:flutter/material.dart';
import '../../core/constants/api_constants.dart';
import '../models/cart_item.dart';
import '../services/api_service.dart';

class CartProvider extends ChangeNotifier {
  CartResponse? _cart;
  bool _isLoading = false;
  String? _errorMessage;

  CartResponse? get cart => _cart;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.get(ApiConstants.cart);
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        _cart = CartResponse.fromJson(data['data']);
        _errorMessage = null;
      } else {
        _errorMessage = data['message'] ?? 'Gagal mengambil keranjang';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addToCart(String productId, int quantity) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.post(
        ApiConstants.cart,
        body: {
          'product_id': productId,
          'quantity': quantity,
        },
      );
      final data = jsonDecode(response.body);
      
      if ((response.statusCode == 200 || response.statusCode == 201) && data['success'] == true) {
        await fetchCart(); // Refresh cart
        return true;
      } else {
        _errorMessage = data['message'] ?? 'Gagal menambah ke keranjang';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> updateQuantity(String cartItemId, int quantity) async {
    if (quantity < 1) return false;
    
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.put(
        '${ApiConstants.cart}/$cartItemId',
        body: {'quantity': quantity},
      );
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        await fetchCart();
        return true;
      } else {
        _errorMessage = data['message'] ?? 'Gagal update keranjang';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> removeFromCart(String cartItemId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.delete('${ApiConstants.cart}/$cartItemId');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        await fetchCart();
        return true;
      } else {
        _errorMessage = data['message'] ?? 'Gagal menghapus item';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> clearCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.delete(ApiConstants.cart);
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        await fetchCart();
        return true;
      } else {
        _errorMessage = data['message'] ?? 'Gagal mengosongkan keranjang';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }
}
