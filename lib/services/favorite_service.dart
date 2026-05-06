import 'package:hive/hive.dart';
import '../models/meal_favorite.dart';

class FavoriteService {
  final Box<MealFavorite> _box = Hive.box<MealFavorite>('favorites');

  List<MealFavorite> getAll() => _box.values.toList();

  bool isFavorite(String idMeal) {
    return _box.values.any((e) => e.idMeal == idMeal);
  }

  Future<void> addFavorite(MealFavorite meal) async {
    await _box.put(meal.idMeal, meal);
  }

  Future<void> removeFavorite(String idMeal) async {
    await _box.delete(idMeal);
  }
}