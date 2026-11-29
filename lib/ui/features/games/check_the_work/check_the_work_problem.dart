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

  static const List<String> _kinds = [
    'equation', 'bodmas', 'percent', 'square',
    'fraction', 'interest', 'unitary', 'triangle',
  ];

  static CheckTheWorkProblem next(Random random) {
    switch (_kinds[random.nextInt(_kinds.length)]) {
      case 'equation':
        return _equation(random);
      case 'bodmas':
        return _bodmas(random);
      case 'percent':
        return _percent(random);
      case 'square':
        return _square(random);
      case 'fraction':
        return _fraction(random);
      case 'interest':
        return _interest(random);
      case 'unitary':
        return _unitary(random);
      default:
        return _triangle(random);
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
        note: '$b बराबर के चिह्न को पार करता है, इसलिए वह घटेगा, जुड़ेगा नहीं।',
      );
    }
    final slip = (d ~/ a) + (random.nextBool() ? 1 : -1);
    return CheckTheWorkProblem(
      question: '${a}x + $b = $c',
      lines: [...right.take(3), 'x = $slip'],
      wrongLine: 3,
      note: '$d ÷ $a = ${d ~/ a} होता है।',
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
      note: 'गुणा जोड़ से पहले किया जाता है।',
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
        question: '$n का $k%',
        lines: [right[0], '= $slip ÷ 100', '= ${slip ~/ 100}'],
        wrongLine: 1,
        note: '$n × $k = $product होता है।',
      );
    }
    return CheckTheWorkProblem(
      question: '$n का $k%',
      lines: [...right.take(2), '= ${product ~/ 10}'],
      wrongLine: 2,
      note: '100 से भाग देने पर दशमलव दो स्थान बाएँ जाता है, '
          'उत्तर ${product ~/ 100} है।',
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
      note: '(a + b)² = a² + 2ab + b² होता है। बीच का पद '
          '${2 * a * b} छूट गया है।',
    );
  }

  // --- adding two fractions, then putting the answer in its lowest terms ----

  static int _hcf(int a, int b) => b == 0 ? a : _hcf(b, a % b);

  static CheckTheWorkProblem _fraction(Random random) {
    const dens = [4, 6, 8, 10, 12];
    final d = dens[random.nextInt(dens.length)];
    final a = 1 + random.nextInt(d - 2);
    final b = 1 + random.nextInt(d - a - 1);
    final sum = a + b;                       // kept under d, so no improper
    final g = _hcf(sum, d);

    List<String> chain(int top) {
      final gg = _hcf(top, d);
      return [
        '= ($a + $b)/$d',
        '= $top/$d',
        gg > 1 ? '= ${top ~/ gg}/${d ~/ gg}' : '= $top/$d',
      ];
    }

    switch (random.nextInt(3)) {
      case 0:
        // The commonest slip of all: the denominators are added too.
        //
        // The last line still simplifies honestly from the faulty one. If it
        // did not, the page would have two wrong lines on it and no single
        // answer to give -- which is the whole invariant this file exists to
        // keep.
        final wrongDen = d + d;
        final gw = _hcf(sum, wrongDen);
        // If nothing reduces, the last two lines would read identically --
        // the same fraction printed twice, with no way to tell which of them
        // the marker is being asked about. Draw again instead.
        if (gw == 1) return _fraction(random);
        return CheckTheWorkProblem(
          question: '$a/$d + $b/$d',
          lines: [
            '= ($a + $b)/$wrongDen',
            '= $sum/$wrongDen',
            '= ${sum ~/ gw}/${wrongDen ~/ gw}',
          ],
          wrongLine: 0,
          note: 'हर समान हो तो हर वही रहता है, केवल अंश जुड़ते हैं।',
        );
      case 1:
        final slip = sum + (random.nextBool() ? 1 : -1);
        if (slip <= 0 || slip >= d) return _fraction(random);
        if (_hcf(slip, d) == 1) return _fraction(random);   // see above
        return CheckTheWorkProblem(
          question: '$a/$d + $b/$d',
          lines: chain(slip),
          wrongLine: 1,
          note: '$a + $b = $sum होता है।',
        );
      default:
        if (g == 1) return _fraction(random);   // nothing to simplify wrongly
        return CheckTheWorkProblem(
          question: '$a/$d + $b/$d',
          lines: [
            '= ($a + $b)/$d',
            '= $sum/$d',
            '= ${sum ~/ g}/$d',               // the top divided, the bottom not
          ],
          wrongLine: 2,
          note: 'अंश और हर दोनों को $g से भाग देना था, '
              'उत्तर ${sum ~/ g}/${d ~/ g} है।',
        );
    }
  }

  // --- simple interest ------------------------------------------------------

  static CheckTheWorkProblem _interest(Random random) {
    const principals = [200, 400, 500, 800, 1000, 1200, 1500, 2000];
    const rates = [2, 4, 5, 8, 10];
    final p = principals[random.nextInt(principals.length)];
    final r = rates[random.nextInt(rates.length)];
    final t = 2 + random.nextInt(4);
    final product = p * r * t;

    if (random.nextBool()) {
      // The year is dropped, which is the slip that looks most like an answer.
      return CheckTheWorkProblem(
        question: '₹$p पर $r% वार्षिक दर से $t वर्ष का साधारण ब्याज',
        lines: [
          '= $p × $r ÷ 100',
          '= ${p * r} ÷ 100',
          '= ₹${p * r ~/ 100}',
        ],
        wrongLine: 0,
        note: 'सूत्र मूलधन × दर × समय ÷ 100 है; $t वर्ष छूट गए, '
            'सही ब्याज ₹${product ~/ 100} है।',
      );
    }
    final slip = product + 100 * (random.nextBool() ? 1 : -1);
    return CheckTheWorkProblem(
      question: '₹$p पर $r% वार्षिक दर से $t वर्ष का साधारण ब्याज',
      lines: [
        '= $p × $r × $t ÷ 100',
        '= $slip ÷ 100',
        '= ₹${slip ~/ 100}',
      ],
      wrongLine: 1,
      note: '$p × $r × $t = $product होता है।',
    );
  }

  // --- the unitary method ---------------------------------------------------

  static CheckTheWorkProblem _unitary(Random random) {
    final unit = 2 + random.nextInt(14);
    final n = 2 + random.nextInt(7);
    final m = 2 + random.nextInt(9);
    final cost = unit * n;

    if (random.nextBool()) {
      final slip = unit + (random.nextBool() ? 1 : -1);
      if (slip <= 0) return _unitary(random);
      return CheckTheWorkProblem(
        question: '$n वस्तुओं का दाम ₹$cost है। $m वस्तुओं का दाम?',
        lines: [
          '1 वस्तु = $cost ÷ $n = ₹$slip',
          '$m वस्तुएँ = $slip × $m',
          '= ₹${slip * m}',
        ],
        wrongLine: 0,
        note: '$cost ÷ $n = $unit होता है।',
      );
    }
    final slip = unit * m + (random.nextBool() ? m : -m);
    return CheckTheWorkProblem(
      question: '$n वस्तुओं का दाम ₹$cost है। $m वस्तुओं का दाम?',
      lines: [
        '1 वस्तु = $cost ÷ $n = ₹$unit',
        '$m वस्तुएँ = $unit × $m',
        '= ₹$slip',
      ],
      wrongLine: 2,
      note: '$unit × $m = ${unit * m} होता है।',
    );
  }

  // --- area of a triangle, with the half forgotten --------------------------

  static CheckTheWorkProblem _triangle(Random random) {
    final b = 2 * (2 + random.nextInt(9));     // even, so the half is whole
    final h = 3 + random.nextInt(14);
    final full = b * h;

    if (random.nextBool()) {
      return CheckTheWorkProblem(
        question: 'आधार $b सेमी और ऊँचाई $h सेमी वाले त्रिभुज का क्षेत्रफल',
        lines: ['= $b × $h', '= $full', '= $full वर्ग सेमी'],
        wrongLine: 0,
        note: 'त्रिभुज का क्षेत्रफल ½ × आधार × ऊँचाई होता है; '
            'आधा लेना रह गया, सही उत्तर ${full ~/ 2} वर्ग सेमी है।',
      );
    }
    final slip = full + 2 * (random.nextBool() ? 1 : -1);
    return CheckTheWorkProblem(
      question: 'आधार $b सेमी और ऊँचाई $h सेमी वाले त्रिभुज का क्षेत्रफल',
      lines: ['= ½ × $b × $h', '= $slip ÷ 2', '= ${slip ~/ 2} वर्ग सेमी'],
      wrongLine: 1,
      note: '$b × $h = $full होता है।',
    );
  }
}
