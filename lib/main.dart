import 'package:coffee_shop_applications/routes/app_route.dart';
import 'package:coffee_shop_applications/themes/theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Coffee Shop Applications',
      debugShowCheckedModeBanner: false,
      theme: AppTheme().appTheme,
      routerConfig: appRouter,
    );
  }
}
