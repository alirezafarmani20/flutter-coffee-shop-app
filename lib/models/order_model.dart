import 'package:hive_ce/hive_ce.dart';

import 'coffee_model.dart';

part 'order_model.g.dart';

@HiveType(typeId: 4)
class OrderModel extends HiveObject {
  @HiveField(0)
  final OrderType orderType;

  @HiveField(1)
  final String? orderAddress;

  @HiveField(2)
  final List<OrderItemModel> orderItems;

  OrderModel({
    required this.orderType,
    required this.orderItems,
    this.orderAddress,
  });
}

@HiveType(typeId: 5)
enum OrderType {
  @HiveField(0)
  deliver('Deliver'),

  @HiveField(1)
  pickUp('Pick Up');

  const OrderType(this.label);

  final String label;
}

@HiveType(typeId: 6)
class OrderItemModel extends HiveObject {
  @HiveField(0)
  final CoffeeModel coffee;

  @HiveField(1)
  final int quantity;

  OrderItemModel({required this.coffee, required this.quantity});
}
