import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/styles.dart';

class GoalHeader extends StatelessWidget {
  const GoalHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Your Goal', style: AppStyles.plusJakartaSans34ExtraBold),
          const SizedBox(height: 7),
          Text(
            'Customize your journey for precision\nperformance.',
            style: AppStyles.inter15Regular,
          ),
        ],
      ),
    );
  }
}
