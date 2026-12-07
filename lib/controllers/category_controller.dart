import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

import '../models/category_model.dart';

/// Manages saved categories and the currently selected category.
class CategoryController extends GetxController {
  static const String boxName = 'categories';

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final Rxn<CategoryModel> selectedCategory = Rxn<CategoryModel>();
  late final Box<CategoryModel> _categoryBox;

  @override
  void onInit() {
    super.onInit();
    _categoryBox = Hive.box<CategoryModel>(boxName);
    _initializeCategories();
  }

  Future<void> _initializeCategories() async {
    await seedDefaultCategories();
    loadCategories();
  }

  /// Adds starter categories when local storage is empty.
  Future<void> seedDefaultCategories() async {
    if (_categoryBox.isNotEmpty) return;

    await _categoryBox.addAll([
      CategoryModel(
        title: 'Espresso',
        description: 'A strong and concentrated coffee.',
      ),
      CategoryModel(
        title: 'Cappuccino',
        description: 'Espresso with steamed milk and milk foam.',
      ),
      CategoryModel(
        title: 'Latte',
        description: 'Espresso with a large amount of steamed milk.',
      ),
      CategoryModel(
        title: 'Americano',
        description: 'Espresso diluted with hot water.',
      ),
      CategoryModel(
        title: 'Mocha',
        description: 'Espresso with chocolate and steamed milk.',
      ),
    ]);
  }

  /// Loads categories and selects the first one when needed.
  void loadCategories() {
    categories.assignAll(_categoryBox.values);
    if (selectedCategory.value == null && categories.isNotEmpty) {
      selectedCategory.value = categories.first;
    }
  }

  /// Makes a category active on the home screen.
  void selectCategory(CategoryModel category) {
    selectedCategory.value = category;
  }

  Future<int> addCategory(CategoryModel category) async {
    final key = await _categoryBox.add(category);
    loadCategories();
    return key;
  }

  Future<void> updateCategory(int key, CategoryModel category) async {
    await _categoryBox.put(key, category);
    loadCategories();
  }

  Future<void> deleteCategory(int key) async {
    await _categoryBox.delete(key);
    loadCategories();
  }
}
