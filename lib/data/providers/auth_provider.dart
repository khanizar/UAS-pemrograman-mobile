import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/api_constants.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isAuthenticated => _token != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('access_token');

    if (_token != null) {
      await getProfile();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> register(String fullName, String email, String password) async {
    _setLoading(true);
    try {
      final response = await ApiService.post(
        ApiConstants.register,
        body: {
          'full_name': fullName,
          'email': email,
          'password': password,
        },
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 201 && data['success'] == true) {
        _setLoading(false);
        return true;
      } else {
        _setError(data['message'] ?? 'Register gagal');
        return false;
      }
    } catch (e) {
      _setError('Terjadi kesalahan: $e');
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      final response = await ApiService.post(
        ApiConstants.login,
        body: {
          'email': email,
          'password': password,
        },
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        _token = data['data']['access_token'];
        await prefs.setString('access_token', _token!);
        
        _user = User.fromJson(data['data']['user']);
        
        _setLoading(false);
        return true;
      } else {
        _setError(data['message'] ?? 'Login gagal');
        return false;
      }
    } catch (e) {
      _setError('Terjadi kesalahan: $e');
      return false;
    }
  }

  Future<void> getProfile() async {
    try {
      final response = await ApiService.get(ApiConstants.profile);
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        _user = User.fromJson(data['data']);
        notifyListeners();
      } else {
        await logout(); // Token expired or invalid
      }
    } catch (e) {
      debugPrint('Error getProfile: $e');
    }
  }

  Future<bool> updateProfile(String fullName, String phone) async {
    _setLoading(true);
    try {
      final response = await ApiService.put(
        ApiConstants.profile,
        body: {
          'full_name': fullName,
          'phone': phone,
        },
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        _user = User.fromJson(data['data']);
        _setLoading(false);
        return true;
      } else {
        _setError(data['message'] ?? 'Gagal update profil');
        return false;
      }
    } catch (e) {
      _setError('Terjadi kesalahan: $e');
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await ApiService.post(ApiConstants.logout);
    } catch (e) {
      // Ignore error on logout api call
    }
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    _token = null;
    _user = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _isLoading = false;
    _errorMessage = message;
    notifyListeners();
  }
}
