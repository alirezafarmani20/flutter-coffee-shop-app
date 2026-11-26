import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

import '../models/category_model.dart';
import '../models/coffee_model.dart';

class CoffeeController extends GetxController {
  static const String boxName = 'coffees';

  final RxList<CoffeeModel> coffees = <CoffeeModel>[].obs;
  late final Box<CoffeeModel> _coffeeBox;

  @override
  void onInit() {
    super.onInit();
    _coffeeBox = Hive.box<CoffeeModel>(boxName);
    _initializeCoffees();
  }

  Future<void> _initializeCoffees() async {
    await seedDefaultCoffees();
    loadCoffees();
  }

  Future<void> seedDefaultCoffees() async {
    if (_coffeeBox.isNotEmpty) return;

    final categoryBox = Hive.box<CategoryModel>('categories');
    CategoryModel category(String title) {
      return categoryBox.values.firstWhere(
        (item) => item.title == title,
        orElse: () => CategoryModel(title: title, description: ''),
      );
    }

    await _coffeeBox.addAll([
      CoffeeModel(
        image: 'lib/assets/images/1.png',
        title: 'Caffe Mocha',
        rate: '4.8',
        description: 'Rich espresso blended with chocolate and steamed milk.',
        size: CoffeeSize.medium,
        price: '4.53',
        categories: [category('Mocha')],
      ),
      CoffeeModel(
        image: 'lib/assets/images/2.png',
        title: 'Cappuccino',
        rate: '4.9',
        description: 'Espresso topped with steamed milk and thick milk foam.',
        size: CoffeeSize.medium,
        price: '4.20',
        categories: [category('Cappuccino')],
      ),
      CoffeeModel(
        image: 'lib/assets/images/3.png',
        title: 'Latte',
        rate: '4.7',
        description: 'Smooth espresso balanced with plenty of warm milk.',
        size: CoffeeSize.large,
        price: '4.75',
        categories: [category('Latte')],
      ),
      CoffeeModel(
        image: 'lib/assets/images/4.png',
        title: 'Americano',
        rate: '4.6',
        description: 'Bold espresso softened with hot water.',
        size: CoffeeSize.small,
        price: '3.80',
        categories: [category('Americano')],
      ),
      CoffeeModel(
        image: 'lib/assets/images/5.png',
        title: 'Espresso',
        rate: '4.9',
        description: 'A concentrated shot with a rich aroma and strong flavor.',
        size: CoffeeSize.small,
        price: '3.20',
        categories: [category('Espresso')],
      ),
    ]);
  }

  void loadCoffees() {
    coffees.assignAll(_coffeeBox.values);
  }

  Future<int> addCoffee(CoffeeModel coffee) async {
    final key = await _coffeeBox.add(coffee);
    loadCoffees();
    return key;
  }

  Future<void> updateCoffee(int key, CoffeeModel coffee) async {
    await _coffeeBox.put(key, coffee);
    loadCoffees();
  }

  Future<void> deleteCoffee(int key) async {
    await _coffeeBox.delete(key);
    loadCoffees();
  }
}
