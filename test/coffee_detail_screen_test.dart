// Tests coffee detail interactions and the Buy Now flow.
import 'package:coffee_shop_applications/views/screens/coffee_detail_screen.dart';
import 'package:coffee_shop_applications/views/screens/order_screen.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_detail_widgets.dart';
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
      initialLocation: '/detail',
      routes: [
        GoRoute(
          path: '/detail',
          builder: (context, state) => CoffeeDetailScreen(coffee: coffee),
        ),
        GoRoute(
          path: '/order',
          builder: (context, state) => const OrderScreen(),
        ),
      ],
    );
  });

  tearDown(() {
    router.dispose();
    Get.reset();
  });

  testWidgets('shows the coffee details and available sizes', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Detail'), findsOneWidget);
    expect(find.text(coffee.title), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text(coffee.rate), findsOneWidget);
    expect(find.text('Buy Now'), findsOneWidget);
    expect(find.text('S'), findsOneWidget);
    expect(find.text('M'), findsOneWidget);
    expect(find.text('L'), findsOneWidget);
  });

  testWidgets('heart button toggles the coffee favorite state', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    expect(controller.isFavorite(coffee), isTrue);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('size selection and description expansion respond to taps', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('L'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('L'));
    await tester.pump();
    expect(
      tester
          .widget<CoffeeSizeOption>(find.byType(CoffeeSizeOption).last)
          .selected,
      isTrue,
    );

    await tester.ensureVisible(find.textContaining('Read More'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Read More'));
    await tester.pump();
    expect(find.textContaining('Read Less'), findsOneWidget);
  });

  testWidgets('Buy Now adds the coffee and opens the order route', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Buy Now'));
    await tester.pumpAndSettle();

    expect(controller.cartItems.single.coffee.title, coffee.title);
    expect(controller.cartItems.single.quantity, 1);
    expect(find.text(coffee.title), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);
  });
}
