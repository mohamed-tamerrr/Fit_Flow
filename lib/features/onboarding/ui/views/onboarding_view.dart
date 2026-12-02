import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/onboarding_app_bar.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/onboarding_body.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/onboarding_bottom_bar.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundGray,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingAppBar(),
            Expanded(child: OnboardingBody()),
            OnboardingBottomBar(),
          ],
        ),
      ),
    );
  }
}
