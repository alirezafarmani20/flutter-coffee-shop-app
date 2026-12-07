import 'package:coffee_shop_applications/res/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the main app tabs and highlights the current section.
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
    final currentLocation = GoRouter.of(context)
        .routeInformationProvider
        .value
        .uri
        .path;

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
          final isSelected = currentLocation == '/home'
              ? index == 0
              : currentLocation == '/favorit'
              ? index == 1
              : currentLocation == '/order'
              ? index == 2
              : index == _selectedIndex;

          return InkWell(
            key: ValueKey('bottom-navigation-$index'),
            onTap: () {
              if (index == 0) {
                setState(() => _selectedIndex = 0);
                context.go('/home');
              } else if (index == 1) {
                setState(() => _selectedIndex = 1);
                context.go('/favorit');
              } else if (index == 2) {
                setState(() => _selectedIndex = 2);
                context.go('/order');
              } else {
                setState(() => _selectedIndex = index);
              }
            },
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
