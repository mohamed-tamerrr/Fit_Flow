import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/core/theme/styles.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.6,
            child: Image.asset(
              'assets/images/onboarding_image.png',
              fit: BoxFit.cover,
            ),
          ),
          Image.asset('assets/images/Gradient.png', fit: BoxFit.cover),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'RECOMMENDED',
                  style: AppStyles.inter10SemiBoldUppercase.copyWith(
                    color: AppColors.primaryBlue,
                  ),
                ),
                Text('Optimal recovery cycle', style: AppStyles.inter11Medium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
