import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/core/theme/styles.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/recommendation_card.dart';

class WeeklyAvailabilitySection extends StatelessWidget {
  const WeeklyAvailabilitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Text('Weekly Availability', style: AppStyles.plusJakartaSans18Bold),
        const SizedBox(height: 16),
        const _DayPicker(),
        const SizedBox(height: 16),
        const RecommendationCard(),
      ],
    );
  }
}

class _DayPicker extends StatelessWidget {
  const _DayPicker();

  @override
  Widget build(BuildContext context) {
    final days = ['2 Days', '3 Days', '4 Days', '5+ Days'];
    const selectedIndex = 1;

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: List.generate(days.length, (i) {
          final isActive = i == selectedIndex;
          return Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primaryBlue : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Text(
                  days[i],
                  style: AppStyles.inter13SemiBold.copyWith(
                    color: isActive ? AppColors.white : AppColors.mutedText,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
