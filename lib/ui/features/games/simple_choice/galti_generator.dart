/// Find the mistake: three lines of arithmetic, at most one of them wrong.
///
/// This replaces a hand-written bank of thirty-six chains. Thirty-six is two
/// and a half rounds, after which he was being shown sums he had already
/// done; and the fault was not that the bank was small but that it was a
/// bank at all, because this is the one kind of question a few lines of code
/// can make for ever without repeating. The old thirty-six were checked
/// before they were thrown away -- every one of them was arithmetically
/// sound, and the generator below produces the same shapes.
///
/// The invariant that makes it a puzzle rather than a mess is the one Check
/// the Copy needed too: every line after the mistake must follow correctly
/// FROM THE MISTAKE. If the second line drops a digit and the third is then
/// worked from the right number, there are two wrong lines and no single
/// answer to give. So the chain is computed once from the honest values and
/// once from the faulty one, and only the faulty chain is shown.
///
/// About one chain in five has no mistake at all. Without that, "there is a
/// mistake somewhere" is free information and the question is only ever
/// which line -- and a man who taught for forty years knows that a clean
/// page is a real answer.
///
/// Everything stays in whole positive numbers. A negative in the middle of
/// a chain is a different and harder question than the one being asked.
library;

import 'dart:math';

import 'choice_question.dart';

const String _none = 'कोई ग़लती नहीं';
const List<String> _lineNames = [
  'पहली पंक्ति',
  'दूसरी पंक्ति',
  'तीसरी पंक्ति',
];

/// A slip that is wrong by a little, the way a tired pupil is wrong.
///
/// Being out by one or two, or by ten, is a mistake. Being out by 143 is a
/// typing error, and he will spot it without doing any arithmetic at all,
/// which means the question has taught him nothing.
int _slip(Random r, int truth) {
  const deltas = [1, 2, 3, 4, 10, 20];
  final d = deltas[r.nextInt(deltas.length)];
  final out = r.nextBool() ? truth + d : truth - d;
  return out <= 0 ? truth + d : out;
}

ChoiceQuestion _chain(Random r) {
  final plusFirst = r.nextBool();
  final a = 12 + r.nextInt(38);
  final b = 2 + r.nextInt(plusFirst ? 30 : a - 2); // subtraction stays positive
  final step1 = plusFirst ? a + b : a - b;

  final d = 2 + r.nextInt(8);
  final plusLast = r.nextBool();
  final f = 2 + r.nextInt(40);

  // Which line is wrong: 0, 1, 2, or none at all (one in five).
  //
  // The line is drawn separately rather than taken as roll % 3, which made
  // the second line wrong only a fifth as often as the other two -- a bias
  // a regular player would feel long before he could name it.
  final wrong = r.nextInt(10) < 2 ? -1 : r.nextInt(3);

  // Line one, honest or not; everything downstream follows from whatever it
  // actually says.
  final shown1 = wrong == 0 ? _slip(r, step1) : step1;
  final step2 = shown1 * d;
  final shown2 = wrong == 1 ? _slip(r, step2) : step2;
  final step3 = plusLast ? shown2 + f : shown2 - f;
  final shown3 = wrong == 2 ? _slip(r, step3) : step3;

  if (step3 <= 0 || shown3 <= 0) return _chain(r); // no negatives on the page

  final prompt = '$a ${plusFirst ? '+' : '−'} $b = $shown1\n'
      '$shown1 × $d = $shown2\n'
      '$shown2 ${plusLast ? '+' : '−'} $f = $shown3';

  final answer = wrong == -1 ? _none : _lineNames[wrong];
  final options = <String>[answer];
  for (final o in [..._lineNames, _none]) {
    if (!options.contains(o)) options.add(o);
  }

  return ChoiceQuestion(
    prompt: prompt,
    note: 'ग़लती कहाँ है?',
    options: options,
    answer: 0,
  );
}

List<ChoiceQuestion> buildGalti(Random random, int count) {
  final out = <ChoiceQuestion>[];
  final seen = <String>{};
  var guard = 0;
  while (out.length < count && guard < count * 60) {
    guard++;
    final q = _chain(random);
    if (!seen.add(q.prompt)) continue;
    out.add(q);
  }
  return out;
}
