import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/views/screens/coffee_detail_screen.dart';
import 'package:coffee_shop_applications/views/screens/favorit_screen.dart';
import 'package:coffee_shop_applications/views/screens/home_screen.dart';
import 'package:coffee_shop_applications/views/screens/notfication_screen.dart';
import 'package:coffee_shop_applications/views/screens/onboarding_screen.dart';
import 'package:coffee_shop_applications/views/screens/order_screen.dart';
import 'package:go_router/go_router.dart';

/// Maps app paths to their screens.
final GoRouter appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/coffee-detail',
      builder: (context, state) {
        final coffee = state.extra as CoffeeModel;
        return CoffeeDetailScreen(coffee: coffee);
      },
    ),
    GoRoute(
      path: '/favorit',
      builder: (context, state) => const FavoritScreen(),
    ),
    GoRoute(path: '/order', builder: (context, state) => const OrderScreen()),
    GoRoute(
      path: '/notfication',
      builder: (context, state) => const NotificationScreen(),
    ),
  ],
);
