import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:coffee_shop_applications/res/color.dart';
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
                  _FeatureIcon(icon: Icons.delivery_dining),
                  const SizedBox(width: 10),
                  _FeatureIcon(icon: Icons.coffee),
                  const SizedBox(width: 10),
                  _FeatureIcon(icon: Icons.local_drink),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xffFBBE21), size: 22),
                  const SizedBox(width: 6),
                  Text(
                    coffee.rate,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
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
                      child: _SizeOption(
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
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Price',
                        style: TextStyle(color: mutedColor, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$ ${coffee.price}',
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.addToCart(coffee);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Coffee added to cart'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Buy Now',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A small icon tile used for the coffee features.
class _FeatureIcon extends StatelessWidget {
  const _FeatureIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: AppColor.primaryColor, size: 24),
    );
  }
}

/// A selectable button for one coffee size.
class _SizeOption extends StatelessWidget {
  const _SizeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xffF9F2ED) : Colors.white,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: selected ? AppColor.primaryColor : const Color(0xffE3E3E3),
              width: selected ? 1.2 : 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColor.primaryColor : const Color(0xff2A2A2A),
              fontSize: 16,
              fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
