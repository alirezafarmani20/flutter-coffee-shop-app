import 'package:coffee_shop_applications/res/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class BottombavigationbarWidgets extends StatefulWidget {
  const BottombavigationbarWidgets({super.key});

  @override
  State<BottombavigationbarWidgets> createState() =>
      _BottombavigationbarWidgetsState();
}

class _BottombavigationbarWidgetsState
    extends State<BottombavigationbarWidgets> {
  int _selectedIndex = 0;

  static const List<String> _icons = [
    'lib/assets/icons/home.svg',
    'lib/assets/icons/heart.svg',
    'lib/assets/icons/bag.svg',
    'lib/assets/icons/notif.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64 + MediaQuery.paddingOf(context).bottom,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_icons.length, (index) {
          final isSelected = index == _selectedIndex;

          return InkWell(
            onTap: () => setState(() => _selectedIndex = index),
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              width: 64,
              height: 56,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    _icons[index],
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isSelected
                          ? AppColor.primaryColor
                          : const Color(0xffA2A2A2),
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: isSelected ? 18 : 0,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
