import 'package:coffee_shop_applications/res/string.dart';
import 'package:coffee_shop_applications/views/widgets/app_widgets/app_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Welcomes the user and provides a route into the coffee catalog.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('lib/assets/images/background.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: 24,
                right: 24,
                bottom: 24,
                child: Column(
                  children: [
                    Text(
                      AppString.onboardingTitle,
                      style: const TextStyle(
                        color: Color(0xffFFFFFF),
                        fontSize: 32,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppString.onboardingText,
                      style: TextStyle(
                        color: Color(0xffA2A2A2),
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                      softWrap: true,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    AppButton(
                      text: AppString.onboardingButton,
                      onPressed: () {
                        context.go('/home');
                      },
                      height: 56,
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffC67C4E),
                        foregroundColor: const Color(0xffFFFFFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
