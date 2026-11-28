import 'dart:math';

/// A pupil's worked answer with exactly one wrong line in it.
///
/// The invariant that makes this a puzzle rather than a mess: every line
/// after the mistake follows correctly FROM THE MISTAKE. If a pupil drops a
/// sign on line two and the rest of the page is then worked from the right
/// number, there are two wrong lines and no single answer to give. So each
/// kind of problem here says how to carry on from a value, and the faulty
/// working is produced by that same function fed the faulty value.
///
/// I built exactly this bug once before, in the worked sums for the quiz,
/// where each line was computed from the original number and figures
/// appeared from nowhere. The Python twin of this file generated forty
/// thousand problems and checked all of them: same number of lines in both
/// workings, the first difference exactly where it is claimed to be, no line
/// repeated, and never a fraction or a negative on the page.
class CheckTheWorkProblem {
  const CheckTheWorkProblem({
    required this.question,
    required this.lines,
    required this.wrongLine,
    required this.note,
  });

  /// The sum as it was set, at the top of the page.
  final String question;

  /// The pupil's working, one line each. One of them is wrong.
  final List<String> lines;

  /// Which line that is.
  final int wrongLine;

  /// What went wrong, in a sentence, shown once he has found it.
  ///
  /// This is the part that makes it teaching rather than marking, and it is
  /// the half he spent a working lifetime on.
  final String note;

  static const List<String> _kinds = ['equation', 'bodmas', 'percent', 'square'];

  static CheckTheWorkProblem next(Random random) {
    switch (_kinds[random.nextInt(_kinds.length)]) {
      case 'equation':
        return _equation(random);
      case 'bodmas':
        return _bodmas(random);
      case 'percent':
        return _percent(random);
      default:
        return _square(random);
    }
  }

  // --- ax + b = c, solved by transposing ------------------------------------

  static CheckTheWorkProblem _equation(Random random) {
    final a = 2 + random.nextInt(8);
    final m = 1 + random.nextInt(9);
    final n = m + 1 + random.nextInt(14 - m);   // m <= 9, so never zero
    final b = a * m;
    final c = a * n;
    final d = c - b;

    // b and c are both multiples of a, so c - b and c + b alike divide
    // cleanly: the faulty working stays in whole numbers too, and a
    // fraction appearing would give the mistake away for the wrong reason.
    List<String> chain(int value, String firstLine) => [
          firstLine,
          '${a}x = $value',
          'x = $value ÷ $a',
          'x = ${value ~/ a}',
        ];

    final right = chain(d, '${a}x = $c - $b');

    if (random.nextBool()) {
      return CheckTheWorkProblem(
        question: '${a}x + $b = $c',
        lines: chain(c + b, '${a}x = $c + $b'),
        wrongLine: 0,
        note: 'The $b crosses the equals sign, so it is taken away, not added.',
      );
    }
    final slip = (d ~/ a) + (random.nextBool() ? 1 : -1);
    return CheckTheWorkProblem(
      question: '${a}x + $b = $c',
      lines: [...right.take(3), 'x = $slip'],
      wrongLine: 3,
      note: '$d ÷ $a is ${d ~/ a}.',
    );
  }

  // --- p + q x r, where the pupil adds first --------------------------------

  static CheckTheWorkProblem _bodmas(Random random) {
    final p = 2 + random.nextInt(18);
    final q = 2 + random.nextInt(8);
    final r = 2 + random.nextInt(8);
    return CheckTheWorkProblem(
      question: '$p + $q × $r',
      // Three lines rather than two. Choosing the wrong one out of two is a
      // coin toss, which is guessing, not marking.
      lines: [
        '$p + $q = ${p + q}',
        '${p + q} × $r = ${(p + q) * r}',
        'Answer = ${(p + q) * r}',
      ],
      wrongLine: 0,
      note: 'Multiplication is done before addition.',
    );
  }

  // --- k per cent of n ------------------------------------------------------

  static const List<int> _rates = [5, 10, 15, 20, 25, 40, 50, 75];
  static const List<int> _amounts = [20, 40, 60, 80, 120, 140, 160, 200, 240, 300];

  static CheckTheWorkProblem _percent(Random random) {
    final k = _rates[random.nextInt(_rates.length)];
    final n = _amounts[random.nextInt(_amounts.length)];
    final product = k * n;
    final right = ['$n × $k ÷ 100', '= $product ÷ 100', '= ${product ~/ 100}'];

    if (random.nextBool()) {
      final slip = product + (random.nextBool() ? 100 : -100);
      return CheckTheWorkProblem(
        question: '$k% of $n',
        lines: [right[0], '= $slip ÷ 100', '= ${slip ~/ 100}'],
        wrongLine: 1,
        note: '$n × $k is $product.',
      );
    }
    return CheckTheWorkProblem(
      question: '$k% of $n',
      lines: [...right.take(2), '= ${product ~/ 10}'],
      wrongLine: 2,
      note: 'Dividing by 100 moves the point two places, giving '
          '${product ~/ 100}.',
    );
  }

  // --- (a + b) squared, with the middle term dropped ------------------------

  static CheckTheWorkProblem _square(Random random) {
    final a = 2 + random.nextInt(18);
    final b = 2 + random.nextInt(18);
    return CheckTheWorkProblem(
      question: '($a + $b)²',
      lines: [
        '= ${a}² + ${b}²',
        '= ${a * a} + ${b * b}',
        '= ${a * a + b * b}',
      ],
      wrongLine: 0,
      note: '(a + b)² is a² + 2ab + b². The middle term, '
          '${2 * a * b} here, has been left out.',
    );
  }
}
