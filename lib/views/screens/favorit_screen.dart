import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_product_card.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_rating.dart';
import 'package:coffee_shop_applications/views/widgets/empty_favorites.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Displays saved coffees and links back to their detail pages.
class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoffeeController>();

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Favorites',
                    style: TextStyle(
                      color: Color(0xff2A2A2A),
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Your favorite coffees',
                    style: TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                final favorites = controller.favoriteCoffees;
                if (favorites.isEmpty) {
                  return const EmptyFavorites();
                }

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  itemCount: favorites.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 270,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final coffee = favorites[index];

                    return CoffeeProductCard(
                      coffee: coffee,
                      onTap: () {
                        context.push('/coffee-detail', extra: coffee);
                      },
                      titleAction: SizedBox(
                        width: 32,
                        height: 32,
                        child: IconButton(
                          onPressed: () => controller.toggleFavorite(coffee),
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            Icons.favorite,
                            color: AppColor.primaryColor,
                            size: 20,
                          ),
                        ),
                      ),
                      footer: Row(
                        children: [
                          CoffeeRating(rate: coffee.rate),
                          const Spacer(),
                          Text(
                            '\$${coffee.price}',
                            style: TextStyle(
                              color: AppColor.appBlack,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottombavigationbarWidgets(),
    );
  }
}
