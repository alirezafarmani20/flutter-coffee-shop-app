import 'package:coffee_shop_applications/routes/app_route.dart';
import 'package:coffee_shop_applications/themes/theme.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'hive_registrar.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();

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
