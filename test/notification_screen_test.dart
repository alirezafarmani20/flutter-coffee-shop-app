// Tests notification display, read state, and bottom-tab navigation.
import 'package:coffee_shop_applications/views/screens/notfication_screen.dart';
import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'support/test_coffee_data.dart';

void main() {
  late TestCoffeeController controller;
  late GoRouter router;

  setUp(() {
    controller = registerTestCoffeeController();
    router = GoRouter(
      initialLocation: '/notfication',
      routes: [
        GoRoute(
          path: '/notfication',
          builder: (context, state) => const NotificationScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const Scaffold(
            body: Center(child: Text('Home screen')),
            bottomNavigationBar: BottombavigationbarWidgets(),
          ),
        ),
      ],
    );
  });

  tearDown(() {
    router.dispose();
    Get.reset();
  });

  testWidgets('shows an empty state when there are no notifications', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('No notifications yet'), findsOneWidget);
  });

  testWidgets('shows cart and successful order notifications', (tester) async {
    controller.addToCart(createTestCoffee());
    controller.addOrderConfirmedNotification();

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('Order confirmed'), findsOneWidget);
    expect(find.text('Added to cart'), findsOneWidget);
    expect(find.text('Caffe Mocha is now in your cart.'), findsOneWidget);
    expect(controller.unreadNotificationCount, 0);
  });

  testWidgets('notification navigation tab opens the screen', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    controller.addToCart(createTestCoffee());
    await tester.pump();
    router.go('/home');
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('bottom-navigation-3')));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(controller.unreadNotificationCount, 0);
  });
}
