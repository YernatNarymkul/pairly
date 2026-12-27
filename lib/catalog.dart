import 'package:flutter/material.dart';

import 'models.dart';

Word _w(String slug, String v1, String en, String pron, String kz, String ru) {
  return Word(id: '$slug-$v1', en: en, pron: pron, kz: kz, ru: ru);
}

Category _cat(
  String slug,
  String title,
  String subtitle,
  IconData icon,
  List<(String, String, String, String, String)> entries,
) {
  return Category(
    slug: slug,
    title: title,
    subtitle: subtitle,
    icon: icon,
    words: [for (final e in entries) _w(slug, e.$1, e.$2, e.$3, e.$4, e.$5)],
  );
}

final List<Category> kCategories = [
  _cat('group1', 'Группа 1 — База речи (1–10)', 'Самые частые глаголы',
      Icons.menu_book_outlined, [
    ('be', 'be – was/were – been', '[би – уоз/уэ – бин]', 'болу', 'быть'),
    ('have', 'have – had – had', '[хэв – хэд – хэд]', 'ие болу', 'иметь'),
    ('do', 'do – did – done', '[ду – дид – дан]', 'істеу', 'делать'),
    ('go', 'go – went – gone', '[гоу – уэнт – гон]', 'бару', 'идти'),
    ('say', 'say – said – said', '[сэй – сэд – сэд]', 'айту', 'сказать'),
    ('get', 'get – got – got', '[гет – гот – гот]', 'алу', 'получать'),
    (
      'make',
      'make – made – made',
      '[мэйк – мэйд – мэйд]',
      'жасау',
      'создавать'
    ),
    ('know', 'know – knew – known', '[ноу – нью – ноун]', 'білу', 'знать'),
    ('see', 'see – saw – seen', '[си – со – син]', 'көру', 'видеть'),
    ('come', 'come – came – come', '[кам – кэйм – кам]', 'келу', 'приходить'),
  ]),
  _cat('group2', 'Группа 2 — -ought / -aught и -t (11–20)', 'Похожее звучание',
      Icons.hearing_outlined, [
    (
      'buy',
      'buy – bought – bought',
      '[бай – бот – бот]',
      'сатып алу',
      'покупать'
    ),
    (
      'bring',
      'bring – brought – brought',
      '[брин – брот – брот]',
      'әкелу',
      'приносить'
    ),
    (
      'think',
      'think – thought – thought',
      '[синк – сот – сот]',
      'ойлау',
      'думать'
    ),
    (
      'catch',
      'catch – caught – caught',
      '[кэч – кот – кот]',
      'ұстап алу',
      'ловить'
    ),
    (
      'teach',
      'teach – taught – taught',
      '[тич – тот – тот]',
      'үйрету',
      'учить'
    ),
    (
      'build',
      'build – built – built',
      '[билд – билт – билт]',
      'салу',
      'строить'
    ),
    (
      'send',
      'send – sent – sent',
      '[сэнд – сэнт – сэнт]',
      'жіберу',
      'отправлять'
    ),
    (
      'spend',
      'spend – spent – spent',
      '[спэнд – спэнт – спэнт]',
      'жұмсау',
      'тратить'
    ),
    (
      'feel',
      'feel – felt – felt',
      '[фил – фэлт – фэлт]',
      'сезіну',
      'чувствовать'
    ),
    (
      'sleep',
      'sleep – slept – slept',
      '[слип – слэпт – слэпт]',
      'ұйықтау',
      'спать'
    ),
  ]),
  _cat('group3', 'Группа 3 — Одинаковые V2 и V3 (21–30)', 'V2 совпадает с V3',
      Icons.repeat_outlined, [
    (
      'find',
      'find – found – found',
      '[файнд – фаунд – фаунд]',
      'табу',
      'находить'
    ),
    (
      'tell',
      'tell – told – told',
      '[тэл – тоулд – тоулд]',
      'айтып беру',
      'рассказывать'
    ),
    (
      'sell',
      'sell – sold – sold',
      '[сэл – соулд – соулд]',
      'сату',
      'продавать'
    ),
    ('hear', 'hear – heard – heard', '[хиэ – хёд – хёд]', 'есту', 'слышать'),
    ('hold', 'hold – held – held', '[хоулд – хэлд – хэлд]', 'ұстау', 'держать'),
    ('keep', 'keep – kept – kept', '[кип – кэпт – кэпт]', 'сақтау', 'хранить'),
    ('leave', 'leave – left – left', '[лив – лэфт – лэфт]', 'кету', 'уходить'),
    ('meet', 'meet – met – met', '[мит – мэт – мэт]', 'кездесу', 'встречать'),
    ('sit', 'sit – sat – sat', '[сит – сэт – сэт]', 'отыру', 'сидеть'),
    ('win', 'win – won – won', '[уин – уан – уан]', 'жеңу', 'побеждать'),
  ]),
  _cat('group4', 'Группа 4 — Три формы по ритму (31–40)', 'Три разные формы',
      Icons.graphic_eq_outlined, [
    (
      'drink',
      'drink – drank – drunk',
      '[дринк – дрэнк – дранк]',
      'ішу',
      'пить'
    ),
    ('swim', 'swim – swam – swum', '[суим – суэм – суам]', 'жүзу', 'плавать'),
    ('sing', 'sing – sang – sung', '[син – сэн – сан]', 'ән айту', 'петь'),
    (
      'begin',
      'begin – began – begun',
      '[бигин – бигэн – биган]',
      'бастау',
      'начинать'
    ),
    ('run', 'run – ran – run', '[ран – рэн – ран]', 'жүгіру', 'бегать'),
    ('give', 'give – gave – given', '[гив – гэйв – гивн]', 'беру', 'давать'),
    (
      'take',
      'take – took – taken',
      '[тэйк – тук – тэйкн]',
      'қолға алу',
      'брать'
    ),
    ('eat', 'eat – ate – eaten', '[ит – эйт – итн]', 'жеу', 'есть'),
    (
      'write',
      'write – wrote – written',
      '[райт – роут – ритн]',
      'жазу',
      'писать'
    ),
    (
      'speak',
      'speak – spoke – spoken',
      '[спик – споук – споукн]',
      'сөйлеу',
      'говорить'
    ),
  ]),
  _cat('group5', 'Группа 5 — Одинаковые + частые (41–50)', 'Школа и быт',
      Icons.school_outlined, [
    ('put', 'put – put – put', '[пут – пут – пут]', 'қою', 'класть'),
    ('cut', 'cut – cut – cut', '[кат – кат – кат]', 'кесу', 'резать'),
    ('read', 'read – read – read', '[рид – рэд – рэд]', 'оқу', 'читать'),
    ('cost', 'cost – cost – cost', '[кост – кост – кост]', 'тұру', 'стоить'),
    ('let', 'let – let – let', '[лэт – лэт – лэт]', 'рұқсат ету', 'позволять'),
    (
      'break',
      'break – broke – broken',
      '[брэйк – броук – броукн]',
      'сындыру',
      'ломать'
    ),
    (
      'choose',
      'choose – chose – chosen',
      '[чуз – чоуз – чоузн]',
      'таңдау',
      'выбирать'
    ),
    (
      'draw',
      'draw – drew – drawn',
      '[дро – дру – дрон]',
      'сурет салу',
      'рисовать'
    ),
    ('fly', 'fly – flew – flown', '[флай – флу – флоун]', 'ұшу', 'летать'),
    ('wear', 'wear – wore – worn', '[уэа – уо – уон]', 'кию', 'носить'),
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
