import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

import '../models/app_notification.dart';
import '../models/category_model.dart';
import '../models/coffee_model.dart';
import '../models/order_model.dart';

/// Manages coffee data, favorites, and cart items.
class CoffeeController extends GetxController {
  static const String boxName = 'coffees';

  final RxList<CoffeeModel> coffees = <CoffeeModel>[].obs;
  final RxList<CoffeeModel> favoriteCoffees = <CoffeeModel>[].obs;
  final RxList<OrderItemModel> cartItems = <OrderItemModel>[].obs;
  final RxList<AppNotification> notifications = <AppNotification>[].obs;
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

  /// Adds sample coffees that are missing from local storage.
  Future<void> seedDefaultCoffees() async {
    final categoryBox = Hive.box<CategoryModel>('categories');
    CategoryModel category(String title) {
      return categoryBox.values.firstWhere(
        (item) => item.title == title,
        orElse: () => CategoryModel(title: title, description: ''),
      );
    }

    const legacyTitles = {
      'Caffe Mocha',
      'Cappuccino',
      'Latte',
      'Americano',
      'Espresso',
    };
    final legacyKeys = _coffeeBox.keys.where((key) {
      final coffee = _coffeeBox.get(key);
      return coffee != null && legacyTitles.contains(coffee.title);
    }).toList();
    if (legacyKeys.isNotEmpty) {
      await _coffeeBox.deleteAll(legacyKeys);
    }

    final existingTitles = _coffeeBox.values
        .map((coffee) => coffee.title)
        .toSet();

    // Create sample products for each coffee category.
    final coffeesToAdd = <CoffeeModel>[
      for (var i = 1; i <= 10; i++)
        CoffeeModel(
          image: 'lib/assets/images/${((i - 1) % 5) + 1}.png',
          title: 'Caffe Mocha $i',
          rate: (4.5 + (i % 5) * 0.1).toStringAsFixed(1),
          description:
              'A chocolate mocha coffee with a rich and smooth flavor.',
          size: i.isEven ? CoffeeSize.large : CoffeeSize.medium,
          price: (4.2 + i * 0.15).toStringAsFixed(2),
          categories: [category('Mocha')],
        ),
      for (var i = 1; i <= 10; i++)
        CoffeeModel(
          image: 'lib/assets/images/${((i - 1) % 5) + 1}.png',
          title: 'Cappuccino $i',
          rate: (4.4 + (i % 5) * 0.1).toStringAsFixed(1),
          description: 'Espresso with silky steamed milk and soft milk foam.',
          size: i.isEven ? CoffeeSize.medium : CoffeeSize.small,
          price: (3.8 + i * 0.12).toStringAsFixed(2),
          categories: [category('Cappuccino')],
        ),
      for (var i = 1; i <= 10; i++)
        CoffeeModel(
          image: 'lib/assets/images/${((i - 1) % 5) + 1}.png',
          title: 'Latte $i',
          rate: (4.5 + (i % 5) * 0.1).toStringAsFixed(1),
          description: 'A creamy latte with balanced espresso and warm milk.',
          size: i.isOdd ? CoffeeSize.large : CoffeeSize.medium,
          price: (4.0 + i * 0.14).toStringAsFixed(2),
          categories: [category('Latte')],
        ),
      for (var i = 1; i <= 10; i++)
        CoffeeModel(
          image: 'lib/assets/images/${((i - 1) % 5) + 1}.png',
          title: 'Americano $i',
          rate: (4.3 + (i % 5) * 0.1).toStringAsFixed(1),
          description:
              'Bold espresso diluted with hot water for a clean taste.',
          size: i.isEven ? CoffeeSize.large : CoffeeSize.small,
          price: (3.5 + i * 0.11).toStringAsFixed(2),
          categories: [category('Americano')],
        ),
      for (var i = 1; i <= 10; i++)
        CoffeeModel(
          image: 'lib/assets/images/${((i - 1) % 5) + 1}.png',
          title: 'Espresso $i',
          rate: (4.6 + (i % 5) * 0.1).toStringAsFixed(1),
          description:
              'A concentrated espresso shot with rich aroma and flavor.',
          size: CoffeeSize.small,
          price: (2.8 + i * 0.10).toStringAsFixed(2),
          categories: [category('Espresso')],
        ),
    ].where((coffee) => !existingTitles.contains(coffee.title)).toList();

    if (coffeesToAdd.isNotEmpty) {
      await _coffeeBox.addAll(coffeesToAdd);
    }
  }

  /// Refreshes the observable coffee list from local storage.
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

  List<CoffeeModel> coffeesInCategory(CategoryModel category) {
    return coffees
        .where(
          (coffee) =>
              coffee.categories.any((item) => item.title == category.title),
        )
        .toList();
  }

  /// Checks whether a coffee is in the favorites list.
  bool isFavorite(CoffeeModel coffee) {
    return favoriteCoffees.any((favorite) => favorite.title == coffee.title);
  }

  /// Adds a coffee to favorites or removes it if already saved.
  void toggleFavorite(CoffeeModel coffee) {
    if (isFavorite(coffee)) {
      favoriteCoffees.removeWhere((favorite) => favorite.title == coffee.title);
    } else {
      favoriteCoffees.add(coffee);
    }
  }

  /// Adds a coffee to the cart or increases its quantity.
  void addToCart(CoffeeModel coffee) {
    final existingIndex = cartItems.indexWhere(
      (item) => item.coffee.title == coffee.title,
    );

    if (existingIndex == -1) {
      cartItems.add(OrderItemModel(coffee: coffee, quantity: 1));
    } else {
      final existingItem = cartItems[existingIndex];
      cartItems[existingIndex] = OrderItemModel(
        coffee: existingItem.coffee,
        quantity: existingItem.quantity + 1,
      );
    }

    _addNotification(
      title: 'Added to cart',
      message: '${coffee.title} is now in your cart.',
      type: AppNotificationType.productAdded,
    );
  }

  /// Adds a notification after a successful checkout.
  void addOrderConfirmedNotification() {
    _addNotification(
      title: 'Order confirmed',
      message: 'Your order was placed successfully.',
      type: AppNotificationType.orderConfirmed,
    );
  }

  /// Marks all notifications as read when the user opens the notification list.
  void markNotificationsAsRead() {
    notifications.assignAll(
      notifications
          .map((notification) => notification.copyWith(isRead: true))
          .toList(),
    );
  }

  int get unreadNotificationCount =>
      notifications.where((notification) => !notification.isRead).length;

  void _addNotification({
    required String title,
    required String message,
    required AppNotificationType type,
  }) {
    notifications.insert(
      0,
      AppNotification(
        title: title,
        message: message,
        createdAt: DateTime.now(),
        type: type,
      ),
    );
  }

  /// Reduces the quantity or removes the coffee when it reaches zero.
  void decreaseCartQuantity(CoffeeModel coffee) {
    final existingIndex = cartItems.indexWhere(
      (item) => item.coffee.title == coffee.title,
    );
    if (existingIndex == -1) return;

    final existingItem = cartItems[existingIndex];
    if (existingItem.quantity == 1) {
      cartItems.removeAt(existingIndex);
    } else {
      cartItems[existingIndex] = OrderItemModel(
        coffee: existingItem.coffee,
        quantity: existingItem.quantity - 1,
      );
    }
  }

  /// Empties the cart after an order is submitted.
  void clearCart() {
    cartItems.clear();
  }

  int get cartCount => cartItems.fold(0, (sum, item) => sum + item.quantity);
}
