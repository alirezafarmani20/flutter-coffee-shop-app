import 'package:coffee_shop_applications/res/string.dart';
import 'package:coffee_shop_applications/views/widgets/search_widgets.dart';
import 'package:coffee_shop_applications/views/widgets/set_location.dart';
import 'package:material_ui/material_ui.dart';

/// Groups the location, search field, and promotion banner.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 280,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xff111111), Color(0xff313131)],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 54, right: 24, left: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppString.location,
                    style: const TextStyle(
                      color: Color(0xffA2A2A2),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const SetLocation(),
                  const SizedBox(height: 16),
                  const SearchWidgets(),
                ],
              ),
            ),
          ),
          const Positioned(
            top: 220,
            left: 0,
            right: 0,
            child: Align(alignment: Alignment.topCenter, child: _PromoBanner()),
          ),
        ],
      ),
    );
  }
}

/// Shows the current home-screen promotion.
class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 327,
      height: 140,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        image: DecorationImage(
          image: AssetImage('lib/assets/images/Banner 1.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xffED5151),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Promo',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 203),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff111111).withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    AppString.buyonegetoneFree,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
