import 'package:coffee_shop_applications/res/color.dart';
import 'package:material_ui/material_ui.dart';

/// Guides the user when the favorites list is empty.
class EmptyFavorites extends StatelessWidget {
  const EmptyFavorites({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, color: AppColor.primaryColor, size: 56),
            const SizedBox(height: 16),
            const Text(
              'No favorites yet',
              style: TextStyle(
                color: Color(0xff2A2A2A),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap the heart on a coffee to save it here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
