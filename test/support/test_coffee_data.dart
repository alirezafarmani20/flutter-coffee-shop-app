import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/app_notification.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/models/order_model.dart';
import 'package:get/get.dart';

/// Supplies reactive coffee state without initializing Hive.
class TestCoffeeController extends GetxController implements CoffeeController {
  @override
  final RxList<CoffeeModel> coffees = <CoffeeModel>[].obs;

  @override
  final RxList<CoffeeModel> favoriteCoffees = <CoffeeModel>[].obs;

  @override
  final RxList<OrderItemModel> cartItems = <OrderItemModel>[].obs;

  @override
  final RxList<AppNotification> notifications = <AppNotification>[].obs;

  @override
  bool isFavorite(CoffeeModel coffee) {
    return favoriteCoffees.any((item) => item.title == coffee.title);
  }

  @override
  void toggleFavorite(CoffeeModel coffee) {
    if (isFavorite(coffee)) {
      favoriteCoffees.removeWhere((item) => item.title == coffee.title);
    } else {
      favoriteCoffees.add(coffee);
    }
  }

  @override
  void addToCart(CoffeeModel coffee) {
    final index = cartItems.indexWhere(
      (item) => item.coffee.title == coffee.title,
    );
    if (index == -1) {
      cartItems.add(OrderItemModel(coffee: coffee, quantity: 1));
    } else {
      final item = cartItems[index];
      cartItems[index] = OrderItemModel(
        coffee: item.coffee,
        quantity: item.quantity + 1,
      );
    }

    notifications.insert(
      0,
      AppNotification(
        title: 'Added to cart',
        message: '${coffee.title} is now in your cart.',
        createdAt: DateTime.now(),
        type: AppNotificationType.productAdded,
      ),
    );
  }

  @override
  void addOrderConfirmedNotification() {
    notifications.insert(
      0,
      AppNotification(
        title: 'Order confirmed',
        message: 'Your order was placed successfully.',
        createdAt: DateTime.now(),
        type: AppNotificationType.orderConfirmed,
      ),
    );
  }

  @override
  void markNotificationsAsRead() {
    notifications.assignAll(
      notifications
          .map((notification) => notification.copyWith(isRead: true))
          .toList(),
    );
  }

  @override
  int get unreadNotificationCount =>
      notifications.where((notification) => !notification.isRead).length;

  @override
  void decreaseCartQuantity(CoffeeModel coffee) {
    final index = cartItems.indexWhere(
      (item) => item.coffee.title == coffee.title,
    );
    if (index == -1) return;

    final item = cartItems[index];
    if (item.quantity == 1) {
      cartItems.removeAt(index);
    } else {
      cartItems[index] = OrderItemModel(
        coffee: item.coffee,
        quantity: item.quantity - 1,
      );
    }
  }

  @override
  void clearCart() {
    cartItems.clear();
  }

  @override
  int get cartCount =>
      cartItems.fold(0, (total, item) => total + item.quantity);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TestCoffeeController registerTestCoffeeController() {
  final controller = TestCoffeeController();
  Get.put<CoffeeController>(controller);
  return controller;
}

CoffeeModel createTestCoffee({
  String image = 'lib/assets/images/1.png',
  String title = 'Caffe Mocha',
  String rate = '4.8',
  String description = 'A rich mocha coffee.',
  CoffeeSize size = CoffeeSize.medium,
  String price = '4.50',
}) {
  return CoffeeModel(
    image: image,
    title: title,
    rate: rate,
    description: description,
    size: size,
    price: price,
    categories: [],
  );
}
