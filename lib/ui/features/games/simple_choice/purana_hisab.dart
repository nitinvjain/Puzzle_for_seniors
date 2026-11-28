/// Reckoning in annas.
///
/// Sixteen annas to the rupee, four pice to the anna. India decimalised in
/// 1957, when he was fifteen: he did his school arithmetic in annas, bought
/// things in annas, and would have taught the conversion to the first
/// classes that had to learn both. It is the one kind of sum that is at once
/// his subject and his childhood.
///
/// Why this rather than the old weights, which the Naap Tol game already
/// covers: that game asks him to recall a conversion factor -- how many tola
/// in a seer -- and recall of an isolated fact is the thing this illness
/// takes first. This asks him to *calculate*, which is overlearned
/// procedure, and procedure is what it leaves alone the longest. The money
/// is also far better known than the weights: चवन्नी and अठन्नी are still
/// everyday words, while छटाँक is not.
///
/// Generated rather than written down, like Check the Copy, so it never runs
/// out and never repeats its way into being learnt by rote.
///
/// Everything is in whole annas. No fractions of an anna appear anywhere,
/// because a remainder in pice would turn a familiar sum into an unfamiliar
/// one, and the point is that this is ground he has stood on since he was a
/// boy.
library;

import 'dart:math';

import 'choice_question.dart';

/// Annas written the way they are spoken: "1 रुपया 4 आने", not "20 आने".
String _spoken(int annas) {
  final rupees = annas ~/ 16;
  final rest = annas % 16;
  final r = rupees == 1 ? '1 रुपया' : '$rupees रुपये';
  final a = rest == 1 ? '1 आना' : '$rest आने';
  if (rupees == 0) return a;
  if (rest == 0) return r;
  return '$r $a';
}

String _annasOnly(int annas) => annas == 1 ? '1 आना' : '$annas आने';

/// Four options with the answer first; the screen shuffles the display order.
///
/// Distractors are near misses by construction -- a rupee out, an anna or
/// two out, the two numbers added instead of multiplied -- because an option
/// that is wildly wrong is not an option, it is scenery. Duplicates and any
/// distractor that collides with the answer are dropped, and the list is
/// topped up from a widening spread so it always reaches four.
ChoiceQuestion _q(String prompt, String note, String answer, List<String> near,
    String Function(int) fmt, int value) {
  final options = <String>[answer];
  for (final n in near) {
    if (options.length == 4) break;
    // A backstop, not the main defence: the generators below are written not
    // to offer a nought or a negative, but one of them only has to slip once
    // for "0 आने" to appear on screen as a possible answer, which looks like
    // a broken app rather than a wrong option.
    if (n.startsWith('0 ') || n.startsWith('0') && n.length == 1) continue;
    if (n.contains('-') || n.contains('−')) continue;
    if (!options.contains(n)) options.add(n);
  }
  for (var step = 1; options.length < 4; step++) {
    for (final delta in [step, -step]) {
      final v = value + delta;
      if (v <= 0) continue;
      final candidate = fmt(v);
      if (!options.contains(candidate)) {
        options.add(candidate);
        if (options.length == 4) break;
      }
    }
  }
  return ChoiceQuestion(
      prompt: prompt, note: note, options: options, answer: 0);
}

/// 4, 8 and 12 annas only: those are the three that have a plain Hindi word
/// for the answer. Six annas is three-eighths of a rupee, which nobody has
/// ever said out loud.
ChoiceQuestion _fraction(Random rnd) {
  const names = {4: 'चौथाई रुपया', 8: 'आधा रुपया', 12: 'पौन रुपया'};
  final annas = [4, 8, 12][rnd.nextInt(3)];
  final answer = names[annas]!;
  return ChoiceQuestion(
    prompt: '${_annasOnly(annas)} = कितना रुपया?',
    note: '16 आने = 1 रुपया',
    options: [
      answer,
      ...names.values.where((v) => v != answer),
      'सवा रुपया',
    ],
    answer: 0,
  );
}

/// The coins by their own names, which is the one piece of recall here, and
/// the safest kind: these words are still in use.
ChoiceQuestion _coin(Random rnd) {
  const coins = {
    'इकन्नी': 1,
    'दुअन्नी': 2,
    'चवन्नी': 4,
    'अठन्नी': 8,
  };
  final name = coins.keys.elementAt(rnd.nextInt(coins.length));
  final annas = coins[name]!;
  return _q(
    '$name कितने आने की होती है?',
    'पुराने सिक्के',
    _annasOnly(annas),
    [for (final v in coins.values.where((v) => v != annas)) _annasOnly(v)],
    _annasOnly,
    annas,
  );
}

/// Addition that crosses a rupee, which is the whole difficulty of
/// base-sixteen money and the reason it was taught at all.
ChoiceQuestion _add(Random rnd) {
  final a = 5 + rnd.nextInt(11);
  final b = 5 + rnd.nextInt(11);
  final total = a + b;
  return _q(
    '${_annasOnly(a)} + ${_annasOnly(b)} =\u00A0?',
    '16 आने = 1 रुपया',
    _spoken(total),
    [_spoken(total + 1), _spoken(total - 1), _annasOnly(total)],
    _spoken,
    total,
  );
}

/// Change from a rupee: the commonest sum of his boyhood, done at a counter.
ChoiceQuestion _change(Random rnd) {
  final cost = 1 + rnd.nextInt(15);
  final left = 16 - cost;
  return _q(
    '${_annasOnly(cost)} की वस्तु ख़रीदकर 1 रुपया दिया। कितने आने वापस मिलेंगे?',
    '16 आने = 1 रुपया',
    _annasOnly(left),
    [
      _annasOnly(left + 1),
      // left is 1 when the item cost fifteen annas, and "0 आने" is not an
      // option, it is a bug on the screen.
      _annasOnly(left > 1 ? left - 1 : left + 2),
      _annasOnly(cost),
    ],
    _annasOnly,
    left,
  );
}

/// Rupees and annas into annas, and back again.
ChoiceQuestion _toAnnas(Random rnd) {
  final rupees = 1 + rnd.nextInt(4);
  final annas = 1 + rnd.nextInt(15);
  final total = rupees * 16 + annas;
  return _q(
    '${_spoken(total)} में कुल कितने आने हैं?',
    '16 आने = 1 रुपया',
    '$total',
    ['${total + 1}', '${total - 1}', '${rupees + annas}'],
    (v) => '$v',
    total,
  );
}

ChoiceQuestion _toRupees(Random rnd) {
  final total = 17 + rnd.nextInt(63);
  return _q(
    '${_annasOnly(total)} =\u00A0?',
    '16 आने = 1 रुपया',
    _spoken(total),
    [_spoken(total + 1), _spoken(total - 1), _spoken(total + 16)],
    _spoken,
    total,
  );
}

/// Unit price times quantity, kept small enough to do in the head.
ChoiceQuestion _multiply(Random rnd) {
  final each = 2 + rnd.nextInt(7);
  final many = 2 + rnd.nextInt(5);
  final total = each * many;
  return _q(
    '$many वस्तुएँ, हर एक ${_annasOnly(each)} की। कुल दाम?',
    '16 आने = 1 रुपया',
    _spoken(total),
    [_spoken(total + each), _spoken(total - each), _spoken(each + many)],
    _spoken,
    total,
  );
}

/// The 1957 changeover, which he lived through at fifteen.
///
/// Only multiples of four annas, so the answer is a whole number of new
/// paise: an anna is 6.25 new paise and nobody wants that on the screen.
ChoiceQuestion _decimal(Random rnd) {
  final annas = [4, 8, 12, 16][rnd.nextInt(4)];
  final paise = annas * 100 ~/ 16;
  return _q(
    '${_annasOnly(annas)} आज के कितने पैसे हुए?',
    '1957 में रुपया 100 नए पैसे का हुआ',
    '$paise पैसे',
    [
      '${paise + 25} पैसे',
      // Four annas is twenty-five paise, so taking twenty-five off would
      // offer nought.
      '${paise > 25 ? paise - 25 : paise + 50} पैसे',
      '${annas * 4} पैसे',
    ],
    (v) => '$v पैसे',
    paise,
  );
}

/// The eight kinds, dealt so that one round is a spread rather than eight of
/// the same thing.
List<ChoiceQuestion> buildPuranaHisab(Random random, int count) {
  final makers = <ChoiceQuestion Function(Random)>[
    _fraction, _coin, _add, _change, _toAnnas, _toRupees, _multiply, _decimal,
  ];
  final out = <ChoiceQuestion>[];
  final seen = <String>{};
  var guard = 0;
  while (out.length < count && guard < count * 40) {
    guard++;
    final q = makers[random.nextInt(makers.length)](random);
    // The same sum twice in one round reads as a mistake by the app.
    if (!seen.add(q.prompt)) continue;
    out.add(q);
  }
  return out;
}
