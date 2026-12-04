import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/core/theme/styles.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/recommendation_card.dart';
import 'package:fit_flow/generated/l10n.dart';

class WeeklyAvailabilitySection extends StatefulWidget {
  const WeeklyAvailabilitySection({super.key});

  @override
  State<WeeklyAvailabilitySection> createState() =>
      _WeeklyAvailabilitySectionState();
}

class _WeeklyAvailabilitySectionState extends State<WeeklyAvailabilitySection> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Text(
          S.of(context).weeklyAvailability,
          style: AppStyles.plusJakartaSans18Bold,
        ),
        const SizedBox(height: 16),
        _DayPicker(
          selectedIndex: _selectedIndex,
          onDaySelected: (index) => setState(() => _selectedIndex = index),
        ),
        if (_selectedIndex == 1) ...[
          const SizedBox(height: 16),
          const RecommendationCard(),
        ],
      ],
    );
  }
}

class _DayPicker extends StatelessWidget {
  const _DayPicker({
    required this.selectedIndex,
    required this.onDaySelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onDaySelected;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final days = [s.twoDays, s.threeDays, s.fourDays, s.fivePlusDays];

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
            child: GestureDetector(
              onTap: () => onDaySelected(i),
              behavior: HitTestBehavior.opaque,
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
            ),
          );
        }),
      ),
    );
  }
}
