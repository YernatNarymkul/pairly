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
      'read – read – read',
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
      expect(tile.height, lessThan(120), reason: text);
    }
  });

  testWidgets('translation tiles show kazakh above smaller russian',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 156,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  WordTile(
                    text: 'рұқсат ету',
                    subtitle: 'позволять',
                    state: WordVisual.idle,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('рұқсат ету'), findsOneWidget);
    expect(find.text('позволять'), findsOneWidget);

    final kazakh = tester.widget<Text>(find.text('рұқсат ету'));
    final russian = tester.widget<Text>(find.text('позволять'));
    expect(kazakh.style?.fontSize, 19.5);
    expect(russian.style?.fontSize, 19.5 * 0.7);

    final tile = tester.getSize(find.byType(WordTile));
    expect(tile.width, 156);
    expect(tile.height, lessThan(120));
  });

  testWidgets('english tiles show forms above smaller transcription',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 156,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  WordTile(
                    text: 'be – was/were – been',
                    subtitle: '[би – уоз/уэ – бин]',
                    state: WordVisual.idle,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('be – was/were – been'), findsOneWidget);
    expect(find.text('[би – уоз/уэ – бин]'), findsOneWidget);

    final english = tester.widget<Text>(find.text('be – was/were – been'));
    final pron = tester.widget<Text>(find.text('[би – уоз/уэ – бин]'));
    expect(english.style?.fontSize, 19.5);
    expect(pron.style?.fontSize, 19.5 * 0.7);

    final tile = tester.getSize(find.byType(WordTile));
    expect(tile.width, 156);
    expect(tile.height, lessThan(120));
  });
}
