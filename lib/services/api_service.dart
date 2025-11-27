import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/models.dart';

class ApiService {
  final String baseUrl = '$apiBaseUrl/api';

  Future<Business> setupBusiness(Business business) async {
    final response = await http.post(
      Uri.parse('$baseUrl/business/setup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(business.toJson()),
    );

    if (response.statusCode == 201) {
      return Business.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to setup business: ${response.body}');
    }
  }

  Future<Business> restoreBusiness() async {
    final response = await http.post(
      Uri.parse('$baseUrl/business/restore'),
    );

    if (response.statusCode == 200) {
      return Business.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to restore business: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> getDashboardSummary() async {
    final response = await http.get(
      Uri.parse('$baseUrl/business/dashboard-summary'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to get dashboard summary: ${response.body}');
    }
  }

  Future<List<Sale>> getSales() async {
    final response = await http.get(
      Uri.parse('$baseUrl/sales'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Sale.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get sales: ${response.body}');
    }
  }

  Future<List<Expense>> getExpenses() async {
    final response = await http.get(
      Uri.parse('$baseUrl/expenses'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Expense.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get expenses: ${response.body}');
    }
  }

  Future<Sale> addSale(Sale sale) async {
    final response = await http.post(
      Uri.parse('$baseUrl/sales'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(sale.toJson()),
    );

    if (response.statusCode == 201) {
      return Sale.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add sale: ${response.body}');
    }
  }

  Future<List<Item>> getItems() async {
    final response = await http.get(
      Uri.parse('$baseUrl/items'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Item.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get items: ${response.body}');
    }
  }
}