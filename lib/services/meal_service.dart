import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';
import '../models/meal_detail.dart';

class MealService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Ambil daftar resep berdasarkan kategori
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List meals = data['meals'] ?? [];
      return meals.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data resep');
    }
  }

  // Ambil daftar kategori
  Future<List<String>> getCategories() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List categories = data['categories'] ?? [];
      return categories.map<String>((e) => e['strCategory'] as String).toList();
    } else {
      throw Exception('Gagal mengambil kategori');
    }
  }

  Future<MealDetail> getMealDetail(String id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List meals = data['meals'] ?? [];
      if (meals.isEmpty) throw Exception('Resep tidak ditemukan');
      return MealDetail.fromJson(meals[0]);
    } else {
      throw Exception('Gagal mengambil detail resep');
    }
}
}