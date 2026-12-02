import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_option_card.dart';

class GoalSelectionCards extends StatefulWidget {
  const GoalSelectionCards({super.key});

  @override
  State<GoalSelectionCards> createState() => _GoalSelectionCardsState();
}

class _GoalSelectionCardsState extends State<GoalSelectionCards> {
  int _selectedIndex = 1;

  static const _goals = [
    (
      iconPath: 'assets/icons/build_muscle.svg',
      title: 'Build Muscle',
      description: 'Focus on hypertrophy and\nstrength.',
    ),
    (
      iconPath: 'assets/icons/get_strong.svg',
      title: 'Get Strong',
      description: 'Prioritize heavy lifting and power.',
    ),
    (
      iconPath: 'assets/icons/general_fitness.svg',
      title: 'General Fitness',
      description: 'Balanced health and mobility.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_goals.length, (index) {
        final goal = _goals[index];
        return Padding(
          padding: EdgeInsets.only(bottom: index < _goals.length - 1 ? 12 : 0),
          child: GoalOptionCard(
            iconPath: goal.iconPath,
            title: goal.title,
            description: goal.description,
            isSelected: _selectedIndex == index,
            onTap: () => setState(() => _selectedIndex = index),
          ),
        );
      }),
    );
  }
}
