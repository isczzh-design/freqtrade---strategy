import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vocab_review_app/app/app.dart';

void main() {
  testWidgets('app boots into splash page', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VocabularyReviewApp()));
    expect(find.text('Review First Vocab'), findsOneWidget);
  });
}
