import 'package:flutter_test/flutter_test.dart';
import 'package:pairly/catalog.dart';

void main() {
  test('catalog has five groups of ten irregular verbs', () {
    expect(kCategories, hasLength(5));
    expect(kAllWords, hasLength(50));
    for (final category in kCategories) {
      expect(category.words, hasLength(10), reason: category.slug);
    }
  });

  test('english forms, kazakh labels, russian labels, and ids stay unique', () {
    final ids = kAllWords.map((w) => w.id).toSet();
    final english = kAllWords.map((w) => w.en.toLowerCase()).toSet();
    final kazakh = kAllWords.map((w) => w.kz.toLowerCase()).toSet();
    final russian = kAllWords.map((w) => w.ru.toLowerCase()).toSet();

    expect(ids, hasLength(50));
    expect(english, hasLength(50));
    expect(kazakh, hasLength(50));
    expect(russian, hasLength(50));
    expect(
      kAllWords.every(
        (w) => w.kz.isNotEmpty && w.ru.isNotEmpty && w.pron.isNotEmpty,
      ),
      isTrue,
    );
    expect(uniquePool(kAllWords), hasLength(50));
  });

  test('close verb pairs keep distinct kazakh and russian labels', () {
    final byId = {for (final word in kAllWords) word.id: word};
    expect(byId['group1-do']?.ru, 'делать');
    expect(byId['group1-make']?.ru, 'создавать');
    expect(byId['group1-do']?.kz, 'істеу');
    expect(byId['group1-make']?.kz, 'жасау');
    expect(byId['group1-get']?.kz, 'алу');
    expect(byId['group4-take']?.kz, 'қолға алу');
    expect(byId['group1-do']?.en, 'do – did – done');
    expect(byId['group1-be']?.en, 'be – was/were – been');
    expect(byId['group1-be']?.kz, 'болу');
    expect(byId['group5-read']?.en, 'read – read – read');
    expect(byId['group5-read']?.pron, '[рид – рэд – рэд]');
    expect(byId['group1-be']?.pron, '[би – уоз/уэ – бин]');
    expect(byId['group5-read']?.kz, 'оқу');
  });

  test('old category slugs are gone', () {
    expect(categoryBySlug('basics'), isNull);
    expect(categoryBySlug('irregular1'), isNull);
    expect(categoryBySlug('group1')?.words, hasLength(10));
    expect(categoryBySlug('group5')?.words, hasLength(10));
  });
}
