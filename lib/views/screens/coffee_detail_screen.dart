import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_detail_widgets.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_purchase_bar.dart';
import 'package:coffee_shop_applications/views/widgets/coffee_rating.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a coffee's details and lets the user add it to the cart.
class CoffeeDetailScreen extends StatefulWidget {
  const CoffeeDetailScreen({super.key, required this.coffee});

  final CoffeeModel coffee;

  @override
  State<CoffeeDetailScreen> createState() => _CoffeeDetailScreenState();
}

class _CoffeeDetailScreenState extends State<CoffeeDetailScreen> {
  // These values control the options shown on this screen.
  late CoffeeSize _selectedSize;
  bool _descriptionExpanded = false;

  @override
  void initState() {
    super.initState();
    // Start with the size saved for this coffee.
    _selectedSize = widget.coffee.size;
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoffeeController>();
    final coffee = widget.coffee;
    const textColor = Color(0xff2A2A2A);
    const mutedColor = Color(0xffA2A2A2);

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 48,
                child: Row(
                  children: [
                    SizedBox(
                      width: 48,
                      child: IconButton(
                        onPressed: () => context.pop(),
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 22,
                          color: textColor,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Detail',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 48,
                      child: Obx(() {
                        final isFavorite = controller.isFavorite(coffee);
                        return IconButton(
                          onPressed: () => controller.toggleFavorite(coffee),
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            size: 26,
                            color: isFavorite
                                ? AppColor.primaryColor
                                : textColor,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  coffee.image,
                  width: double.infinity,
                  height: 202,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coffee.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: textColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Ice/Hot',
                          style: TextStyle(color: mutedColor, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  CoffeeFeatureIcon(icon: Icons.delivery_dining),
                  const SizedBox(width: 10),
                  CoffeeFeatureIcon(icon: Icons.coffee),
                  const SizedBox(width: 10),
                  CoffeeFeatureIcon(icon: Icons.local_drink),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  CoffeeRating(
                    rate: coffee.rate,
                    iconSize: 22,
                    fontSize: 17,
                    textColor: textColor,
                    spacing: 6,
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    '(230)',
                    style: TextStyle(color: mutedColor, fontSize: 14),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                  color: Color(0xffE3E3E3),
                ),
              ),
              const Text(
                'Description',
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              InkWell(
                onTap: () {
                  setState(() {
                    _descriptionExpanded = !_descriptionExpanded;
                  });
                },
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      color: mutedColor,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(text: '${coffee.description} '),
                      TextSpan(
                        text: _descriptionExpanded ? 'Read Less' : 'Read More',
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  maxLines: _descriptionExpanded ? null : 3,
                  overflow: _descriptionExpanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Size',
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              // Build the choices from the available coffee sizes.
              Row(
                children: [
                  for (final size in CoffeeSize.values) ...[
                    if (size != CoffeeSize.values.first)
                      const SizedBox(width: 16),
                    Expanded(
                      child: CoffeeSizeOption(
                        label: size.label,
                        selected: _selectedSize == size,
                        onTap: () => setState(() => _selectedSize = size),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
      // Keep the purchase controls visible while scrolling.
      bottomNavigationBar: CoffeePurchaseBar(
        price: coffee.price,
        onBuy: () {
          controller.addToCart(coffee);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Coffee added to cart'),
              duration: Duration(seconds: 1),
            ),
          );
        },
      ),
    );
  }
}
