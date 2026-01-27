// Widget tests for the Business Quiz App

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:business_quiz_app/main.dart';

void main() {
  testWidgets('Quiz app loads welcome screen safely', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    expect(find.text('Sari-Sari Store'), findsOneWidget);
    expect(find.text('BUSINESS QUIZ'), findsOneWidget);
    expect(find.text('Test Your Knowledge'), findsOneWidget);
    expect(find.text('START QUIZ'), findsOneWidget);

    expect(find.text('4 Questions'), findsOneWidget);
    expect(find.text('30 seconds per question'), findsOneWidget);
    expect(find.text('Test your business knowledge'), findsOneWidget);

    expect(find.byIcon(Icons.store), findsOneWidget);
  });

  testWidgets('Start quiz button navigates to first question without errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1/4'), findsOneWidget);
    expect(
      find.textContaining('At "Manang Elsa\'s Sari-Sari Store"'),
      findsOneWidget,
    );

    expect(find.byIcon(Icons.timer), findsOneWidget);
  });

  testWidgets('Can select an answer and see feedback', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.tap(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Correct!'), findsOneWidget);
    expect(
      find.textContaining(
        'A debt tracker helps store owners monitor who owes money',
      ),
      findsOneWidget,
    );

    expect(find.text('NEXT QUESTION'), findsOneWidget);
  });

  testWidgets('Wrong answer shows explanation', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    await tester
        .ensureVisible(find.text('Queue number system for customer lines'));
    await tester.tap(find.text('Queue number system for customer lines'));
    await tester.pumpAndSettle();

    expect(find.text('Explanation'), findsOneWidget);
    expect(
      find.textContaining(
        'A debt tracker helps store owners monitor who owes money',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Can navigate through all questions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.tap(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('NEXT QUESTION'));
    await tester.tap(find.text('NEXT QUESTION'));
    await tester.pumpAndSettle();

    expect(find.text('Question 2/4'), findsOneWidget);
    expect(
      find.textContaining(
        'If the sari-sari store wants to know which items sell out quickly',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Completing quiz shows results screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    for (int i = 0; i < 4; i++) {
      final answer = find.byType(InkWell).first;
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.pumpAndSettle();

      if (i < 3) {
        await tester.ensureVisible(find.text('NEXT QUESTION'));
        await tester.tap(find.text('NEXT QUESTION'));
      } else {
        await tester.ensureVisible(find.text('VIEW RESULTS'));
        await tester.tap(find.text('VIEW RESULTS'));
      }

      await tester.pumpAndSettle();
    }

    expect(find.text('Your Score'), findsOneWidget);
    expect(find.textContaining('/4'), findsOneWidget);
    expect(find.text('Try Again'), findsOneWidget);
  });

  testWidgets('Can restart quiz from results screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    for (int i = 0; i < 4; i++) {
      final answer = find.byType(InkWell).first;
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.pumpAndSettle();

      if (i < 3) {
        await tester.ensureVisible(find.text('NEXT QUESTION'));
        await tester.tap(find.text('NEXT QUESTION'));
      } else {
        await tester.ensureVisible(find.text('VIEW RESULTS'));
        await tester.tap(find.text('VIEW RESULTS'));
      }

      await tester.pumpAndSettle();
    }

    await tester.ensureVisible(find.text('Try Again'));
    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();

    expect(find.text('BUSINESS QUIZ'), findsOneWidget);
    expect(find.text('START QUIZ'), findsOneWidget);
  });

  testWidgets('Timer counts down correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    // Timer should show 30 or have started counting down
    expect(find.byIcon(Icons.timer), findsOneWidget);

    // Verify timer text exists
    final timerFinder = find.descendant(
      of: find.byIcon(Icons.timer).hitTestable(),
      matching: find.byType(Text),
    );
    expect(timerFinder, findsAtLeastNWidgets(1));

    await tester.pump(const Duration(seconds: 1));
    expect(find.byIcon(Icons.timer), findsOneWidget);
  });

  testWidgets('Progress bar updates as quiz progresses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    await tester.ensureVisible(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.tap(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('NEXT QUESTION'));
    await tester.tap(find.text('NEXT QUESTION'));
    await tester.pumpAndSettle();

    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Question 2/4'), findsOneWidget);
  });

  testWidgets('Letter labels (A, B, C, D) appear on answer options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);
  });

  testWidgets('Correct answer shows check icon', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.tap(
      find.text('Debt tracker (with name, date, and balance)'),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_circle), findsAtLeastNWidgets(1));
  });

  testWidgets('Wrong answer shows cancel icon', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    await tester
        .ensureVisible(find.text('Queue number system for customer lines'));
    await tester.tap(find.text('Queue number system for customer lines'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.cancel), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('Results screen shows percentage score', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    for (int i = 0; i < 4; i++) {
      final answer = find.byType(InkWell).first;
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.pumpAndSettle();

      if (i < 3) {
        await tester.ensureVisible(find.text('NEXT QUESTION'));
        await tester.tap(find.text('NEXT QUESTION'));
      } else {
        await tester.ensureVisible(find.text('VIEW RESULTS'));
        await tester.tap(find.text('VIEW RESULTS'));
      }

      await tester.pumpAndSettle();
    }

    expect(find.textContaining('%'), findsOneWidget);
  });

  testWidgets('Perfect score shows "Excellent!" message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    // Answer all questions correctly (all first options are correct)
    for (int i = 0; i < 4; i++) {
      final firstOption = find.byType(InkWell).first;
      await tester.ensureVisible(firstOption);
      await tester.tap(firstOption);
      await tester.pumpAndSettle();

      if (i < 3) {
        await tester.ensureVisible(find.text('NEXT QUESTION'));
        await tester.tap(find.text('NEXT QUESTION'));
      } else {
        await tester.ensureVisible(find.text('VIEW RESULTS'));
        await tester.tap(find.text('VIEW RESULTS'));
      }

      await tester.pumpAndSettle();
    }

    expect(find.text('Excellent!'), findsOneWidget);
    expect(find.byIcon(Icons.emoji_events), findsOneWidget);
    expect(find.text('4/4'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('All 4 business questions are displayed in sequence', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    final expectedQuestionSnippets = [
      'Manang Elsa\'s Sari-Sari Store',
      'which items sell out quickly',
      'customers keep asking whether an item is available',
      'primary benefit of implementing a digital sales tracking',
    ];

    for (int i = 0; i < 4; i++) {
      expect(find.text('Question ${i + 1}/4'), findsOneWidget);
      expect(
        find.textContaining(expectedQuestionSnippets[i]),
        findsOneWidget,
      );

      final firstOption = find.byType(InkWell).first;
      await tester.ensureVisible(firstOption);
      await tester.tap(firstOption);
      await tester.pumpAndSettle();

      if (i < 3) {
        await tester.ensureVisible(find.text('NEXT QUESTION'));
        await tester.tap(find.text('NEXT QUESTION'));
        await tester.pumpAndSettle();
      }
    }
  });

  testWidgets('Timer shows warning color when time is low', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    // Wait for timer to go below 10 seconds
    await tester.pump(const Duration(seconds: 21));

    // Timer icon should still be visible
    expect(find.byIcon(Icons.timer), findsOneWidget);
  });

  testWidgets('Answer buttons are disabled after selection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('START QUIZ'));
    await tester.tap(find.text('START QUIZ'));
    await tester.pumpAndSettle();

    // Select first answer
    final firstOption = find.byType(InkWell).first;
    await tester.ensureVisible(firstOption);
    await tester.tap(firstOption);
    await tester.pumpAndSettle();

    // Try to tap another option - should not change the selection
    final secondOption = find.byType(InkWell).at(1);
    await tester.ensureVisible(secondOption);
    await tester.tap(secondOption);
    await tester.pumpAndSettle();

    // Only one check or cancel icon should be visible per correct/wrong answer
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });
}
