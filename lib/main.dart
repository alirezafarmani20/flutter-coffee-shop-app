import 'package:coffee_shop_applications/controllers/category_controller.dart';
import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/category_model.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/routes/app_route.dart';
import 'package:coffee_shop_applications/themes/theme.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'hive_registrar.g.dart';

// Prepare local storage and controllers before showing the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<CategoryModel>(CategoryController.boxName);
  await Hive.openBox<CoffeeModel>(CoffeeController.boxName);
  final categoryController = Get.put(CategoryController());
  await categoryController.seedDefaultCategories();
  categoryController.loadCategories();
  Get.put(CoffeeController());

  runApp(const MyApp());
}

/// Sets up the app theme and route navigation.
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
