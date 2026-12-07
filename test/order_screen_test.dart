// Tests order editing, totals, quantity changes, and checkout.
import 'package:coffee_shop_applications/models/order_model.dart';
import 'package:coffee_shop_applications/views/screens/order_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'support/test_coffee_data.dart';

void main() {
  late TestCoffeeController controller;
  late GoRouter router;
  final coffee = createTestCoffee();

  setUp(() {
    controller = registerTestCoffeeController();
    router = GoRouter(
      initialLocation: '/order',
      routes: [
        GoRoute(
          path: '/order',
          builder: (context, state) => const OrderScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) =>
              const Scaffold(body: Center(child: Text('Home screen'))),
        ),
      ],
    );
  });

  tearDown(() {
    router.dispose();
    Get.reset();
  });

  testWidgets('shows an empty state without order items', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Your order is empty'), findsOneWidget);
    expect(find.text('Browse coffees'), findsOneWidget);
  });

  testWidgets('shows item totals and updates delivery fee for pickup', (
    tester,
  ) async {
    controller.addToCart(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text(coffee.title), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Payment Summary'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('\$ 4.50'), findsWidgets);
    expect(find.text('\$ 1.00'), findsOneWidget);
    expect(find.text('1 Discount is Applied'), findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 600));
    await tester.pumpAndSettle();
    await tester.tap(find.text(OrderType.pickUp.label));
    await tester.pumpAndSettle();
    expect(find.text('Pickup Location'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Payment Summary'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('\$ 0.00'), findsOneWidget);
  });

  testWidgets('canceling address and note edits keeps existing values', (
    tester,
  ) async {
    controller.addToCart(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Edit Address'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Jl. Kpg Sutoyo'), findsOneWidget);

    await tester.tap(find.text('Add Note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Add Note'), findsOneWidget);
    expect(find.textContaining('Note:'), findsNothing);
  });

  testWidgets('quantity buttons update and remove the order item', (
    tester,
  ) async {
    controller.addToCart(coffee);
    controller.addToCart(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pumpAndSettle();
    expect(controller.cartItems, isEmpty);
    expect(find.text('Your order is empty'), findsOneWidget);
  });

  testWidgets('address, note, and payment method can be changed', (
    tester,
  ) async {
    controller.addToCart(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Edit Address'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'New street');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('New street'), findsOneWidget);

    await tester.tap(find.text('Add Note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Leave at the door');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Note: Leave at the door'), findsOneWidget);

    await tester.tap(find.text('Cash/Wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wallet'));
    await tester.pumpAndSettle();
    expect(find.text('Wallet'), findsOneWidget);
  });

  testWidgets('placing an order clears the cart and returns home', (
    tester,
  ) async {
    controller.addToCart(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Order'));
    await tester.pumpAndSettle();

    expect(controller.cartItems, isEmpty);
    expect(controller.notifications.first.title, 'Order confirmed');
    expect(find.text('Home screen'), findsOneWidget);
  });
}
