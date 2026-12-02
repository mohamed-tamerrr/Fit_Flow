import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_header.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_selection_cards.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/weekly_availability_section.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GoalHeader(),
          GoalSelectionCards(),
          WeeklyAvailabilitySection(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
