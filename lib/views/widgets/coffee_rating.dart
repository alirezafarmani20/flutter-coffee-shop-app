import 'package:material_ui/material_ui.dart';

/// Displays a coffee rating with a star icon.
class CoffeeRating extends StatelessWidget {
  const CoffeeRating({
    super.key,
    required this.rate,
    this.iconSize = 16,
    this.fontSize = 12,
    this.textColor = const Color(0xffA2A2A2),
    this.spacing = 4,
  });

  final String rate;
  final double iconSize;
  final double fontSize;
  final Color textColor;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: const Color(0xffFBBE21), size: iconSize),
        SizedBox(width: spacing),
        Text(
          rate,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
