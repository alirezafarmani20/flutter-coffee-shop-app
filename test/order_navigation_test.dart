import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the bag tab opens the order screen', (tester) async {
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
          builder: (context, state) =>
              const Scaffold(body: Center(child: Text('Order screen'))),
        ),
      ],
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.byKey(const ValueKey('bottom-navigation-2')));
    await tester.pumpAndSettle();

    expect(find.text('Order screen'), findsOneWidget);

    router.dispose();
  });
}
