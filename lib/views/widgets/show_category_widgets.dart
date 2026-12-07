import 'package:coffee_shop_applications/controllers/category_controller.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Displays selectable coffee categories.
class ShowCategoryWidgets extends StatefulWidget {
  const ShowCategoryWidgets({super.key});

  @override
  State<ShowCategoryWidgets> createState() => _ShowCategoryWidgetsState();
}

class _ShowCategoryWidgetsState extends State<ShowCategoryWidgets> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CategoryController>();

    return Obx(
      () => SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          itemCount: controller.categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final category = controller.categories[index];
            final isSelected = index == _selectedIndex;

            return InkWell(
              onTap: () {
                setState(() => _selectedIndex = index);
                controller.selectCategory(category);
              },
              borderRadius: BorderRadius.circular(12),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColor.primaryColor : AppColor.appGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  category.title,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColor.appBlack,
                    fontSize: 14,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
