import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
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
              : currentLocation == '/notfication'
              ? index == 3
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
                context.go('/notfication');
              }
            },
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              width: 64,
              height: 56,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (index == 3)
                    Obx(() {
                      final unreadCount =
                          Get.find<CoffeeController>().unreadNotificationCount;
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildIcon(index, isSelected),
                          if (unreadCount > 0)
                            Positioned(
                              right: -7,
                              top: -5,
                              child: Container(
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                decoration: const BoxDecoration(
                                  color: Color(0xffE74C3C),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    unreadCount > 99 ? '99+' : '$unreadCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    })
                  else
                    _buildIcon(index, isSelected),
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

  Widget _buildIcon(int index, bool isSelected) {
    return SvgPicture.asset(
      _icons[index],
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(
        isSelected ? AppColor.primaryColor : const Color(0xffA2A2A2),
        BlendMode.srcIn,
      ),
    );
  }
}
