import 'package:hive/hive.dart';

part 'meal_favorite.g.dart';

@HiveType(typeId: 0)
class MealFavorite extends HiveObject {
  @HiveField(0)
  final String idMeal;

  @HiveField(1)
  final String strMeal;

  @HiveField(2)
  final String strMealThumb;

  MealFavorite({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
  });
}