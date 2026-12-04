import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/styles.dart';
import 'package:fit_flow/generated/l10n.dart';

class SplashBrandingText extends StatelessWidget {
  const SplashBrandingText({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          s.appTitle,
          textAlign: TextAlign.center,
          style: AppStyles.lexend48BoldWhite,
        ),
        const SizedBox(height: 8),
        Text(
          s.elevateYourMovement,
          textAlign: TextAlign.center,
          style: AppStyles.lexend14LightWhite60,
        ),
      ],
    );
  }
}
