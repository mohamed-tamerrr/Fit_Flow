import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_option_card.dart';
import 'package:fit_flow/generated/l10n.dart';

class GoalSelectionCards extends StatefulWidget {
  const GoalSelectionCards({super.key});

  @override
  State<GoalSelectionCards> createState() => _GoalSelectionCardsState();
}

class _GoalSelectionCardsState extends State<GoalSelectionCards> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final goals = [
      (
        iconPath: 'assets/icons/build_muscle.svg',
        title: s.buildMuscleTitle,
        description: s.buildMuscleDescription,
      ),
      (
        iconPath: 'assets/icons/get_strong.svg',
        title: s.getStrongTitle,
        description: s.getStrongDescription,
      ),
      (
        iconPath: 'assets/icons/general_fitness.svg',
        title: s.generalFitnessTitle,
        description: s.generalFitnessDescription,
      ),
    ];

    return Column(
      children: List.generate(goals.length, (index) {
        final goal = goals[index];
        return Padding(
          padding: EdgeInsetsDirectional.only(
            bottom: index < goals.length - 1 ? 12 : 0,
          ),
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
