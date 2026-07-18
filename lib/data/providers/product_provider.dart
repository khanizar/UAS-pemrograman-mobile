// lib\data\providers\product_provider.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import '../../core/constants/api_constants.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;
  
  // Pagination & Filter
  int _currentPage = 1;
  bool _hasMoreData = true;
  String _searchQuery = '';
  String? _selectedCategoryId;
  String _sort = 'newest'; // newest, price_asc, price_desc

  List<Product> get products => _products;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasMoreData => _hasMoreData;
  String? get selectedCategoryId => _selectedCategoryId;
  String get sort => _sort;
  String get searchQuery => _searchQuery;

  Future<void> fetchCategories() async {
    try {
      final response = await ApiService.get(ApiConstants.categories);
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        _categories = (data['data'] as List).map((e) => Category.fromJson(e)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error fetchCategories: $e');
    }
  }

  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _products = [];
      _hasMoreData = true;
    }

    if (!_hasMoreData || _isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      String url = '${ApiConstants.products}?page=$_currentPage&limit=10&sort=$_sort';
      if (_searchQuery.isNotEmpty) url += '&search=$_searchQuery';
      if (_selectedCategoryId != null) url += '&category_id=$_selectedCategoryId';

      final response = await ApiService.get(url);
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        final List<Product> newProducts = (data['data'] as List).map((e) => Product.fromJson(e)).toList();
        
        if (newProducts.isEmpty) {
          _hasMoreData = false;
        } else {
          _products.addAll(newProducts);
          _currentPage++;
        }
      } else {
        _errorMessage = data['message'] ?? 'Gagal mengambil produk';
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    fetchProducts(refresh: true);
  }

  void setCategoryFilter(String? categoryId) {
    _selectedCategoryId = categoryId;
    fetchProducts(refresh: true);
  }

  void setSort(String sort) {
    _sort = sort;
    fetchProducts(refresh: true);
  }

  Future<Product?> getProductDetail(String id) async {
    try {
      final response = await ApiService.get('${ApiConstants.products}/$id');
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        return Product.fromJson(data['data']);
      }
    } catch (e) {
      debugPrint('Error getProductDetail: $e');
    }
    return null;
  }
}
