import 'package:hive_ce/hive_ce.dart';

part 'category_model.g.dart';

@HiveType(typeId: 3)
class CategoryModel extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String description;

  CategoryModel({required this.title, required this.description});
}
