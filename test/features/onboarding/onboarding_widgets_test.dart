import 'package:fit_flow/features/onboarding/ui/widgets/goal_option_card.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/goal_selection_cards.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/recommendation_card.dart';
import 'package:fit_flow/features/onboarding/ui/widgets/weekly_availability_section.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('GoalSelectionCards updates selected goal on tap', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: GoalSelectionCards()),
      ),
    );

    List<GoalOptionCard> cards() =>
        tester.widgetList<GoalOptionCard>(find.byType(GoalOptionCard)).toList();

    expect(cards()[0].isSelected, isFalse);
    expect(cards()[1].isSelected, isTrue);
    expect(cards()[2].isSelected, isFalse);

    await tester.tap(find.text('Build Muscle'));
    await tester.pump();

    expect(cards()[0].isSelected, isTrue);
    expect(cards()[1].isSelected, isFalse);
    expect(cards()[2].isSelected, isFalse);

    await tester.tap(find.text('General Fitness'));
    await tester.pump();

    expect(cards()[0].isSelected, isFalse);
    expect(cards()[1].isSelected, isFalse);
    expect(cards()[2].isSelected, isTrue);
  });

  testWidgets(
    'WeeklyAvailabilitySection shows RecommendationCard only when 3 Days is selected',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: WeeklyAvailabilitySection()),
        ),
      );

      expect(find.byType(RecommendationCard), findsOneWidget);

      await tester.tap(find.text('2 Days'));
      await tester.pump();
      expect(find.byType(RecommendationCard), findsNothing);

      await tester.tap(find.text('4 Days'));
      await tester.pump();
      expect(find.byType(RecommendationCard), findsNothing);

      await tester.tap(find.text('5+ Days'));
      await tester.pump();
      expect(find.byType(RecommendationCard), findsNothing);

      await tester.tap(find.text('3 Days'));
      await tester.pump();
      expect(find.byType(RecommendationCard), findsOneWidget);
    },
  );
}
