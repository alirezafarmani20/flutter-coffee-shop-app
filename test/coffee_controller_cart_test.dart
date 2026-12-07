// Verifies cart quantity changes and checkout notifications.
import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('cart quantity changes and removes an item at zero', () {
    final controller = CoffeeController();
    final coffee = CoffeeModel(
      image: 'coffee.png',
      title: 'Caffe Mocha',
      rate: '4.8',
      description: 'A rich mocha coffee.',
      size: CoffeeSize.medium,
      price: '4.50',
      categories: [],
    );

    controller.addToCart(coffee);
    controller.addToCart(coffee);
    expect(controller.cartItems.single.quantity, 2);
    expect(controller.notifications.length, 2);
    expect(controller.unreadNotificationCount, 2);

    controller.decreaseCartQuantity(coffee);
    expect(controller.cartItems.single.quantity, 1);

    controller.decreaseCartQuantity(coffee);
    expect(controller.cartItems, isEmpty);

    controller.addOrderConfirmedNotification();
    expect(controller.notifications.first.title, 'Order confirmed');
  });
}
