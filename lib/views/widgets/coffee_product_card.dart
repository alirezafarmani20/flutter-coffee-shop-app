import 'package:coffee_shop_applications/models/coffee_model.dart';
import 'package:material_ui/material_ui.dart';

/// Shared card layout for coffee products.
class CoffeeProductCard extends StatelessWidget {
  const CoffeeProductCard({
    super.key,
    required this.coffee,
    required this.onTap,
    required this.footer,
    this.titleAction,
  });

  final CoffeeModel coffee;
  final VoidCallback onTap;
  final Widget footer;
  final Widget? titleAction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  coffee.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    coffee.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xff2A2A2A),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ?titleAction,
              ],
            ),
            const SizedBox(height: 8),
            footer,
          ],
        ),
      ),
    );
  }
}
