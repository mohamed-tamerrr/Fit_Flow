import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/styles.dart';
import 'package:fit_flow/generated/l10n.dart';

class GoalHeader extends StatelessWidget {
  const GoalHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.selectYourGoal, style: AppStyles.plusJakartaSans34ExtraBold),
          const SizedBox(height: 7),
          Text(
            s.selectYourGoalSubtitle,
            style: AppStyles.inter15Regular,
          ),
        ],
      ),
    );
  }
}
