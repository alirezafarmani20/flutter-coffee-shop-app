import 'package:hive_ce/hive_ce.dart';

import 'category_model.dart';

part 'coffee_model.g.dart';

/// Stores the details needed to display and order a coffee.
@HiveType(typeId: 0)
class CoffeeModel extends HiveObject {
  @HiveField(0)
  final String image;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String rate;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final CoffeeSize size;

  @HiveField(5)
  final String price;

  @HiveField(6)
  final List<CategoryModel> categories;

  CoffeeModel({
    required this.image,
    required this.title,
    required this.rate,
    required this.description,
    required this.size,
    required this.price,
    required this.categories,
  });
}

/// Available coffee sizes and their display labels.
@HiveType(typeId: 2)
enum CoffeeSize {
  @HiveField(0)
  small('S'),

  @HiveField(1)
  medium('M'),

  @HiveField(2)
  large('L');

  const CoffeeSize(this.label);

  final String label;
}
