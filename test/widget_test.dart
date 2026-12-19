import 'package:flutter_test/flutter_test.dart';
import 'package:lit_flashcards/main.dart';
import 'package:lit_flashcards/src/terms.dart';

void main() {
  test('every term has a meaning, an example and a topic', () {
    for (final t in terms) {
      expect(t.meaning, isNotEmpty, reason: t.word);
      expect(t.example, isNotEmpty, reason: t.word);
      expect(topics, contains(t.topic));
    }
    expect(terms.map((t) => t.word).toSet().length, terms.length);
  });

  testWidgets('flip a card and mark it known', (tester) async {
    await tester.pumpWidget(const FlashcardsApp());
    expect(find.text(terms.first.word), findsOneWidget);
    expect(find.text('0 of ${terms.length} known'), findsOneWidget);

    await tester.tap(find.text(terms.first.word));
    await tester.pumpAndSettle();
    expect(find.text(terms.first.meaning), findsOneWidget);

    await tester.tap(find.text('I knew it'));
    await tester.pumpAndSettle();
    expect(find.text('1 of ${terms.length} known'), findsOneWidget);
    expect(find.text(terms[1].word), findsOneWidget);
  });

  testWidgets('choosing a topic shows only its cards', (tester) async {
    await tester.pumpWidget(const FlashcardsApp());
    await tester.ensureVisible(find.text('Drama'));
    await tester.tap(find.text('Drama'));
    await tester.pumpAndSettle();
    final drama = terms.where((t) => t.topic == 'Drama').toList();
    expect(find.text('0 of ${drama.length} known'), findsOneWidget);
    expect(find.text(drama.first.word), findsOneWidget);
  });
}
