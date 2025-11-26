import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class BusinessProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  Business? _business;
  bool _isLoading = false;
  String? _error;
  double? _totalOmzet;

  Business? get business => _business;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double? get totalOmzet => _totalOmzet;

  Future<void> setupBusiness(Business business) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _business = await _apiService.setupBusiness(business);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> restoreBusiness() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _business = await _apiService.restoreBusiness();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchDashboardSummary() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final summary = await _apiService.getDashboardSummary();
      _totalOmzet = summary['total_omzet_bulan_ini']?.toDouble();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}