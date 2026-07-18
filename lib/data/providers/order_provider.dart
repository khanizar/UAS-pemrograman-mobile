import 'dart:convert';
import 'package:flutter/material.dart';
import '../../core/constants/api_constants.dart';
import '../models/order.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';
import 'cart_provider.dart';

class OrderProvider extends ChangeNotifier {
  List<Order> _orders = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> checkout(String shippingAddress, String notes, CartProvider cartProvider) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.post(
        ApiConstants.orders,
        body: {
          'shipping_address': shippingAddress,
          'notes': notes,
        },
      );
      final data = jsonDecode(response.body);

      if ((response.statusCode == 200 || response.statusCode == 201) && data['success'] == true) {
        // Notification
        NotificationService().showCheckoutSuccessNotification(
          data['data']['order']['id'].hashCode, // Use hashcode as simple integer ID for notification
        );
        
        // Refresh cart
        await cartProvider.fetchCart();
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = data['message'] ?? 'Checkout gagal';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> fetchOrders() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.get('${ApiConstants.orders}?page=1&limit=50');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        _orders = (data['data'] as List).map((e) => Order.fromJson(e)).toList();
        _errorMessage = null;
      } else {
        _errorMessage = data['message'] ?? 'Gagal mengambil riwayat pesanan';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<Order?> getOrderDetail(String id) async {
    try {
      final response = await ApiService.get('${ApiConstants.orders}/$id');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return Order.fromJson(data['data']);
      }
    } catch (e) {
      debugPrint('Error getOrderDetail: $e');
    }
    return null;
  }
}
