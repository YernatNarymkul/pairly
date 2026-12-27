import 'package:flutter/material.dart';

import 'models.dart';

Word _w(String slug, String v1, String en, String kz, String ru) {
  return Word(id: '$slug-$v1', en: en, kz: kz, ru: ru);
}

Category _cat(
  String slug,
  String title,
  String subtitle,
  IconData icon,
  List<(String, String, String, String)> entries,
) {
  return Category(
    slug: slug,
    title: title,
    subtitle: subtitle,
    icon: icon,
    words: [for (final e in entries) _w(slug, e.$1, e.$2, e.$3, e.$4)],
  );
}

final List<Category> kCategories = [
  _cat('group1', 'Группа 1 — База речи (1–10)', 'Самые частые глаголы',
      Icons.menu_book_outlined, [
    ('be', 'be – was/were – been', 'болу', 'быть'),
    ('have', 'have – had – had', 'ие болу', 'иметь'),
    ('do', 'do – did – done', 'істеу', 'делать'),
    ('go', 'go – went – gone', 'бару', 'идти'),
    ('say', 'say – said – said', 'айту', 'сказать'),
    ('get', 'get – got – got', 'алу', 'получать'),
    ('make', 'make – made – made', 'жасау', 'создавать'),
    ('know', 'know – knew – known', 'білу', 'знать'),
    ('see', 'see – saw – seen', 'көру', 'видеть'),
    ('come', 'come – came – come', 'келу', 'приходить'),
  ]),
  _cat('group2', 'Группа 2 — -ought / -aught и -t (11–20)', 'Похожее звучание',
      Icons.hearing_outlined, [
    ('buy', 'buy – bought – bought', 'сатып алу', 'покупать'),
    ('bring', 'bring – brought – brought', 'әкелу', 'приносить'),
    ('think', 'think – thought – thought', 'ойлау', 'думать'),
    ('catch', 'catch – caught – caught', 'ұстап алу', 'ловить'),
    ('teach', 'teach – taught – taught', 'үйрету', 'учить'),
    ('build', 'build – built – built', 'салу', 'строить'),
    ('send', 'send – sent – sent', 'жіберу', 'отправлять'),
    ('spend', 'spend – spent – spent', 'жұмсау', 'тратить'),
    ('feel', 'feel – felt – felt', 'сезіну', 'чувствовать'),
    ('sleep', 'sleep – slept – slept', 'ұйықтау', 'спать'),
  ]),
  _cat('group3', 'Группа 3 — Одинаковые V2 и V3 (21–30)', 'V2 совпадает с V3',
      Icons.repeat_outlined, [
    ('find', 'find – found – found', 'табу', 'находить'),
    ('tell', 'tell – told – told', 'айтып беру', 'рассказывать'),
    ('sell', 'sell – sold – sold', 'сату', 'продавать'),
    ('hear', 'hear – heard – heard', 'есту', 'слышать'),
    ('hold', 'hold – held – held', 'ұстау', 'держать'),
    ('keep', 'keep – kept – kept', 'сақтау', 'хранить'),
    ('leave', 'leave – left – left', 'кету', 'уходить'),
    ('meet', 'meet – met – met', 'кездесу', 'встречать'),
    ('sit', 'sit – sat – sat', 'отыру', 'сидеть'),
    ('win', 'win – won – won', 'жеңу', 'побеждать'),
  ]),
  _cat('group4', 'Группа 4 — Три формы по ритму (31–40)', 'Три разные формы',
      Icons.graphic_eq_outlined, [
    ('drink', 'drink – drank – drunk', 'ішу', 'пить'),
    ('swim', 'swim – swam – swum', 'жүзу', 'плавать'),
    ('sing', 'sing – sang – sung', 'ән айту', 'петь'),
    ('begin', 'begin – began – begun', 'бастау', 'начинать'),
    ('run', 'run – ran – run', 'жүгіру', 'бегать'),
    ('give', 'give – gave – given', 'беру', 'давать'),
    ('take', 'take – took – taken', 'қолға алу', 'брать'),
    ('eat', 'eat – ate – eaten', 'жеу', 'есть'),
    ('write', 'write – wrote – written', 'жазу', 'писать'),
    ('speak', 'speak – spoke – spoken', 'сөйлеу', 'говорить'),
  ]),
  _cat('group5', 'Группа 5 — Одинаковые + частые (41–50)', 'Школа и быт',
      Icons.school_outlined, [
    ('put', 'put – put – put', 'қою', 'класть'),
    ('cut', 'cut – cut – cut', 'кесу', 'резать'),
    ('read', 'read – read [red] – read [red]', 'оқу', 'читать'),
    ('cost', 'cost – cost – cost', 'тұру', 'стоить'),
    ('let', 'let – let – let', 'рұқсат ету', 'позволять'),
    ('break', 'break – broke – broken', 'сындыру', 'ломать'),
    ('choose', 'choose – chose – chosen', 'таңдау', 'выбирать'),
    ('draw', 'draw – drew – drawn', 'сурет салу', 'рисовать'),
    ('fly', 'fly – flew – flown', 'ұшу', 'летать'),
    ('wear', 'wear – wore – worn', 'кию', 'носить'),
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
  final seenKz = <String>{};
  final seenRu = <String>{};
  final out = <Word>[];
  for (final word in words) {
    final en = word.en.toLowerCase();
    final kz = word.kz.toLowerCase();
    final ru = word.ru.toLowerCase();
    if (seenEn.contains(en) || seenKz.contains(kz) || seenRu.contains(ru)) {
      continue;
    }
    seenEn.add(en);
    seenKz.add(kz);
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
