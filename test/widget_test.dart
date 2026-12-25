import 'package:flutter_test/flutter_test.dart';
import 'package:urdu_ustad/data/curriculum_data.dart';
import 'package:urdu_ustad/main.dart';
import 'package:urdu_ustad/models/curriculum_models.dart';
import 'package:urdu_ustad/state/app_state.dart';

void main() {
  test('Curriculum integrity for Classes 1 to 8', () {
    expect(kAllGrades.length, 8);
    for (var i = 0; i < kAllGrades.length; i++) {
      final grade = kAllGrades[i];
      expect(grade.number, i + 1);
      expect(grade.lessons, isNotEmpty);
      expect(grade.quiz, isNotEmpty);
      expect(grade.matchPairs.length, greaterThanOrEqualTo(4));
      expect(grade.wordBuilders, isNotEmpty);
      expect(grade.flashcards, isNotEmpty);

      for (final q in grade.quiz) {
        expect(q.options.length, greaterThanOrEqualTo(2));
        expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
      }
      for (final wb in grade.wordBuilders) {
        expect(
          wb.letterChunks.join(),
          wb.targetWord,
          reason: 'Word builder ${wb.id} chunks must join to ${wb.targetWord}',
        );
      }
    }
    expect(toUrduDigits(2026), '۲۰۲۶');
  });

  testWidgets('UrduUstadApp renders home screen and switches tabs', (tester) async {
    final appState = AppState();
    await tester.pumpWidget(UrduUstadApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('اردو اُستاد'), findsOneWidget);
    expect(find.text('جماعت اول'), findsOneWidget);
    expect(find.text('جماعت دوم'), findsOneWidget);

    await tester.tap(find.text('ترتیبات'));
    await tester.pumpAndSettle();
    expect(find.text('⚙️ ترتیبات'), findsOneWidget);
    expect(find.text('مہر نستعلیق (نوری انداز)'), findsOneWidget);
    expect(find.text('نوٹو نستعلیق اردو'), findsOneWidget);
  });
}
