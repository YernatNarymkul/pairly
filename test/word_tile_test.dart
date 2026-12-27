import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pairly/models.dart';
import 'package:pairly/widgets/word_tile.dart';

void main() {
  testWidgets('long irregular forms wrap inside a narrow tile', (tester) async {
    const forms = [
      'be – was/were – been',
      'think – thought – thought',
      'begin – began – begun',
      'choose – chose – chosen',
      'read – read [red] – read [red]',
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 156,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final text in forms)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: WordTile(
                        text: text,
                        state: WordVisual.idle,
                        onTap: () {},
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    for (final text in forms) {
      expect(find.text(text), findsOneWidget);
      final tile = tester.getSize(find.widgetWithText(WordTile, text));
      expect(tile.width, 156);
      expect(tile.height, lessThan(108), reason: text);
    }
  });
}
