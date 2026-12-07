import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:coffee_shop_applications/views/widgets/home_header.dart';
import 'package:coffee_shop_applications/views/widgets/show_category_widgets.dart';
import 'package:coffee_shop_applications/views/widgets/show_cofferr_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the location, search, promotion, categories, and coffee list.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Keep the header height within a useful range on different screens.
          final headerHeight = (constraints.maxHeight - 140)
              .clamp(240.0, 376.0)
              .toDouble();

          return Column(
            children: [
              HomeHeader(height: headerHeight),
              const SizedBox(height: 16),
              const ShowCategoryWidgets(),
              const SizedBox(height: 16),
              const ShowCofferrWidgets(),
            ],
          );
        },
      ),
      bottomNavigationBar: const BottombavigationbarWidgets(),
    );
  }
}
