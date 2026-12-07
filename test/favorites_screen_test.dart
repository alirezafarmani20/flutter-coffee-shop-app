import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/views/screens/coffee_detail_screen.dart';
// Tests favorite list states and detail navigation.
import 'package:coffee_shop_applications/views/screens/favorit_screen.dart';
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
      initialLocation: '/favorit',
      routes: [
        GoRoute(
          path: '/favorit',
          builder: (context, state) => const FavoritScreen(),
        ),
        GoRoute(
          path: '/coffee-detail',
          builder: (context, state) =>
              CoffeeDetailScreen(coffee: state.extra as CoffeeModel),
        ),
      ],
    );
  });

  tearDown(() {
    router.dispose();
    Get.reset();
  });

  testWidgets('shows an empty message when there are no favorites', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('No favorites yet'), findsOneWidget);
  });

  testWidgets('lists saved coffee and removes it when its heart is tapped', (
    tester,
  ) async {
    controller.toggleFavorite(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text(coffee.title), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pumpAndSettle();

    expect(controller.favoriteCoffees, isEmpty);
    expect(find.text('No favorites yet'), findsOneWidget);
  });

  testWidgets('opening a favorite shows its detail screen', (tester) async {
    controller.toggleFavorite(coffee);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text(coffee.title));
    await tester.pumpAndSettle();

    expect(find.text('Detail'), findsOneWidget);
    expect(find.text(coffee.title), findsOneWidget);
  });
}
