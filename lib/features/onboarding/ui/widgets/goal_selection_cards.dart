import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_option_card.dart';

class GoalSelectionCards extends StatelessWidget {
  const GoalSelectionCards({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        GoalOptionCard(
          iconPath: 'assets/icons/build_muscle.svg',
          title: 'Build Muscle',
          description: 'Focus on hypertrophy and\nstrength.',
          isSelected: false,
        ),
        SizedBox(height: 12),
        GoalOptionCard(
          iconPath: 'assets/icons/get_strong.svg',
          title: 'Get Strong',
          description: 'Prioritize heavy lifting and power.',
          isSelected: true,
        ),
        SizedBox(height: 12),
        GoalOptionCard(
          iconPath: 'assets/icons/general_fitness.svg',
          title: 'General Fitness',
          description: 'Balanced health and mobility.',
          isSelected: false,
        ),
      ],
    );
  }
}
