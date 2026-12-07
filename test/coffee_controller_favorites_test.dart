import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Verify that toggling a coffee updates the favorites list both ways.
  test('a coffee can be added to and removed from favorites', () {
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

    expect(controller.isFavorite(coffee), isFalse);

    controller.toggleFavorite(coffee);
    expect(controller.isFavorite(coffee), isTrue);
    expect(controller.favoriteCoffees, [coffee]);

    controller.toggleFavorite(coffee);
    expect(controller.isFavorite(coffee), isFalse);
    expect(controller.favoriteCoffees, isEmpty);
  });
}
