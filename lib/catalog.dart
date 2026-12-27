import 'package:flutter/material.dart';

import 'models.dart';

Word _w(String slug, String v1, String en, String ru) {
  return Word(id: '$slug-$v1', en: en, ru: ru);
}

Category _cat(
  String slug,
  String title,
  String subtitle,
  IconData icon,
  List<(String, String, String)> entries,
) {
  return Category(
    slug: slug,
    title: title,
    subtitle: subtitle,
    icon: icon,
    words: [for (final e in entries) _w(slug, e.$1, e.$2, e.$3)],
  );
}

final List<Category> kCategories = [
  _cat('group1', 'Группа 1 — База речи (1–10)', 'Самые частые глаголы',
      Icons.menu_book_outlined, [
    ('be', 'be – was/were – been', 'быть'),
    ('have', 'have – had – had', 'иметь'),
    ('do', 'do – did – done', 'делать'),
    ('go', 'go – went – gone', 'идти'),
    ('say', 'say – said – said', 'сказать'),
    ('get', 'get – got – got', 'получать'),
    ('make', 'make – made – made', 'создавать'),
    ('know', 'know – knew – known', 'знать'),
    ('see', 'see – saw – seen', 'видеть'),
    ('come', 'come – came – come', 'приходить'),
  ]),
  _cat('group2', 'Группа 2 — -ought / -aught и -t (11–20)', 'Похожее звучание',
      Icons.hearing_outlined, [
    ('buy', 'buy – bought – bought', 'покупать'),
    ('bring', 'bring – brought – brought', 'приносить'),
    ('think', 'think – thought – thought', 'думать'),
    ('catch', 'catch – caught – caught', 'ловить'),
    ('teach', 'teach – taught – taught', 'учить'),
    ('build', 'build – built – built', 'строить'),
    ('send', 'send – sent – sent', 'отправлять'),
    ('spend', 'spend – spent – spent', 'тратить'),
    ('feel', 'feel – felt – felt', 'чувствовать'),
    ('sleep', 'sleep – slept – slept', 'спать'),
  ]),
  _cat('group3', 'Группа 3 — Одинаковые V2 и V3 (21–30)', 'V2 совпадает с V3',
      Icons.repeat_outlined, [
    ('find', 'find – found – found', 'находить'),
    ('tell', 'tell – told – told', 'рассказывать'),
    ('sell', 'sell – sold – sold', 'продавать'),
    ('hear', 'hear – heard – heard', 'слышать'),
    ('hold', 'hold – held – held', 'держать'),
    ('keep', 'keep – kept – kept', 'хранить'),
    ('leave', 'leave – left – left', 'уходить'),
    ('meet', 'meet – met – met', 'встречать'),
    ('sit', 'sit – sat – sat', 'сидеть'),
    ('win', 'win – won – won', 'побеждать'),
  ]),
  _cat('group4', 'Группа 4 — Три формы по ритму (31–40)', 'Три разные формы',
      Icons.graphic_eq_outlined, [
    ('drink', 'drink – drank – drunk', 'пить'),
    ('swim', 'swim – swam – swum', 'плавать'),
    ('sing', 'sing – sang – sung', 'петь'),
    ('begin', 'begin – began – begun', 'начинать'),
    ('run', 'run – ran – run', 'бегать'),
    ('give', 'give – gave – given', 'давать'),
    ('take', 'take – took – taken', 'брать'),
    ('eat', 'eat – ate – eaten', 'есть'),
    ('write', 'write – wrote – written', 'писать'),
    ('speak', 'speak – spoke – spoken', 'говорить'),
  ]),
  _cat('group5', 'Группа 5 — Одинаковые + частые (41–50)', 'Школа и быт',
      Icons.school_outlined, [
    ('put', 'put – put – put', 'класть'),
    ('cut', 'cut – cut – cut', 'резать'),
    ('read', 'read – read [red] – read [red]', 'читать'),
    ('cost', 'cost – cost – cost', 'стоить'),
    ('let', 'let – let – let', 'позволять'),
    ('break', 'break – broke – broken', 'ломать'),
    ('choose', 'choose – chose – chosen', 'выбирать'),
    ('draw', 'draw – drew – drawn', 'рисовать'),
    ('fly', 'fly – flew – flown', 'летать'),
    ('wear', 'wear – wore – worn', 'носить'),
  ]),
];

final List<Word> kAllWords = [for (final c in kCategories) ...c.words];

const int kRoundSize = 6;

Category? categoryBySlug(String slug) {
  for (final c in kCategories) {
    if (c.slug == slug) return c;
  }
  return null;
}

List<Word> uniquePool(List<Word> words) {
  final seenEn = <String>{};
  final seenRu = <String>{};
  final out = <Word>[];
  for (final word in words) {
    final en = word.en.toLowerCase();
    final ru = word.ru.toLowerCase();
    if (seenEn.contains(en) || seenRu.contains(ru)) continue;
    seenEn.add(en);
    seenRu.add(ru);
    out.add(word);
  }
  return out;
}

List<Word> pickRound(List<Word> words, List<String> masteredIds,
    {int size = kRoundSize}) {
  final mastered = masteredIds.toSet();
  final unlearned = words.where((w) => !mastered.contains(w.id)).toList();
  final pool = unlearned.length >= size ? unlearned : List<Word>.from(words);
  pool.shuffle();
  return pool.take(size.clamp(0, pool.length)).toList();
}

int masteredInCategory(List<Word> words, List<String> masteredIds) {
  final set = masteredIds.toSet();
  return words.where((w) => set.contains(w.id)).length;
}
