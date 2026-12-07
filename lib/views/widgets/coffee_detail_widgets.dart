import 'package:coffee_shop_applications/res/color.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a coffee feature inside a rounded icon tile.
class CoffeeFeatureIcon extends StatelessWidget {
  const CoffeeFeatureIcon({super.key, required this.icon});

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

/// Shows one selectable coffee size.
class CoffeeSizeOption extends StatelessWidget {
  const CoffeeSizeOption({
    super.key,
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
