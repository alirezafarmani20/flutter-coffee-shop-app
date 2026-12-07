import 'package:coffee_shop_applications/views/screens/order_screen.dart';
// Confirms the bag tab opens the order screen.
import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'support/test_coffee_data.dart';

void main() {
  testWidgets('the bag tab opens the order screen', (tester) async {
    registerTestCoffeeController();
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const Scaffold(
            body: Center(child: Text('Home')),
            bottomNavigationBar: BottombavigationbarWidgets(),
          ),
        ),
        GoRoute(
          path: '/order',
          builder: (context, state) => const OrderScreen(),
        ),
      ],
    );
    addTearDown(() {
      router.dispose();
      Get.reset();
    });

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.byKey(const ValueKey('bottom-navigation-2')));
    await tester.pumpAndSettle();

    expect(find.text('Your order is empty'), findsOneWidget);
  });
}
