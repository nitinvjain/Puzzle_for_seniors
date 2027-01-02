import 'dart:math';

import '../ui/features/games/simple_choice/choice_question.dart';
import 'life_fact.dart';
import 'life_story_templates.dart';

/// Turns the facts a family typed into questions that are fair to answer.
///
/// The family types one word. Everything that makes that word into a real
/// question -- three wrong answers that are the same kind of thing, near
/// enough in length that the right one does not stand out, and never the
/// right answer twice -- happens here.
class LifeStoryBuilder {
  /// Wrong answers are preferred from the family's own other answers before
  /// the built-in lists, because a family in Kerala typing Malayalam place
  /// names should not be offered villages in Baghpat. Their own answers are
  /// always the right region, the right register and the right era.
  static List<String> distractorsFor(
    LifeFact fact,
    List<LifeFact> allFacts,
    Random random,
  ) {
    if (fact.distractors.length >= 3) {
      return fact.distractors.take(3).toList();
    }

    // Candidates are gathered in tiers, best first, and a tier is only
    // opened when the ones above it cannot fill the question.
    //
    // The tiers are the whole point. Sorting every candidate together by
    // nearness in length looks right and is wrong: with sixty-six facts
    // filled in, the bottom tier is large, and a short wrong word of the
    // wrong kind beats a good one of the right kind on length alone. That
    // is how a scooter came to be offered as a degree, a village as a
    // grandson's name, and a man's name among three women's.
    final taken = <String>{_key(fact.answer)};
    final tiers = <List<String>>[];

    List<String> tier(Iterable<String> values) {
      final out = <String>[];
      for (final value in values) {
        final trimmed = value.trim();
        if (trimmed.isEmpty) continue;
        final key = _key(trimmed);
        if (taken.contains(key)) continue;
        taken.add(key);
        out.add(trimmed);
      }
      return out;
    }

    // Whatever the family chose by hand.
    tiers.add(tier(fact.distractors));

    // Numbers are made rather than listed, and they outrank the family's
    // other answers: a year is only plausible against years close to it. Ask
    // which year he retired and offer his birth year beside it and the wrong
    // ones answer themselves -- so the made ones, which sit a few years
    // either side, come first.
    if (fact.pool == LifePools.year) {
      tiers.add(tier(_nearNumbers(
          fact.answer, const <int>[-11, -7, -4, -2, 2, 3, 6, 9],
          floor: 1850, ceiling: 2100)));
    } else if (fact.pool == LifePools.count) {
      tiers.add(tier(_nearNumbers(
          fact.answer, const <int>[-12, -8, -5, -3, 3, 5, 9, 14],
          floor: 1, ceiling: 120)));
    }

    // Their own other answers of the same kind: the best wrong answers there
    // are, because they are real, local and of the right generation.
    if (fact.pool.isNotEmpty) {
      tiers.add(tier(allFacts
          .where((f) => f.id != fact.id && f.pool == fact.pool)
          .map((f) => f.answer)));
    }

    // The built-in list for this kind of thing.
    tiers.add(tier(lifeDistractorPools[fact.pool] ?? const <String>[]));

    // Last resort: any other answer at all. Worse questions, but a question.
    tiers.add(tier(allFacts.where((f) => f.id != fact.id).map((f) => f.answer)));

    // Enough to choose three from with some variety between rounds, without
    // reaching for a tier that does not belong.
    const enough = 6;
    final candidates = <String>[];
    for (final t in tiers) {
      if (candidates.length >= enough) break;
      candidates.addAll(t);
    }

    if (candidates.length <= 3) return candidates;

    // The length tell is the one that survives shuffling: if the true answer
    // is always the longest line on the screen, the game can be won without
    // knowing anything. Sorting by nearness in length and then shuffling a
    // short head keeps the four options comparable without offering the same
    // three wrong answers every time. Now applied within the tiers that were
    // opened, rather than across all of them.
    final target = fact.answer.visibleLength;
    candidates.sort((a, b) =>
        (a.visibleLength - target).abs().compareTo((b.visibleLength - target).abs()));
    final head = candidates.take(max(3, min(8, candidates.length))).toList()
      ..shuffle(random);
    return head.take(3).toList();
  }

  /// One fact as a question, or null when it cannot be made into a fair one.
  static ChoiceQuestion? questionFor(
    LifeFact fact,
    List<LifeFact> allFacts,
    Random random,
  ) {
    final wrong = distractorsFor(fact, allFacts, random);
    if (wrong.length < 3) return null;

    final options = <String>[fact.answer, ...wrong.take(3)];
    options.shuffle(random);
    final answerIndex = options.indexOf(fact.answer);
    if (answerIndex < 0) return null;

    return ChoiceQuestion(
      prompt: fact.prompt,
      note: fact.note,
      options: options,
      answer: answerIndex,
    );
  }

  /// A round. Shuffles the facts and works through them, coming back to the
  /// beginning only when there are fewer facts than questions wanted, so a
  /// family who filled in forty never sees the same question twice in a
  /// sitting.
  static List<ChoiceQuestion> round(
    List<LifeFact> facts,
    Random random,
    int count,
  ) {
    final usable = facts
        .where((f) => f.prompt.trim().isNotEmpty && f.answer.trim().isNotEmpty)
        .toList();
    if (usable.isEmpty) return const <ChoiceQuestion>[];

    // A family who filled in eight gets a round of eight, not the same eight
    // asked twice over with a 15 on the counter. Short and honest beats long
    // and repetitive, and the screen counts from the round it is handed.
    final wanted = min(count, usable.length);

    final out = <ChoiceQuestion>[];
    var deck = <LifeFact>[...usable]..shuffle(random);
    var at = 0;

    // Bounded rather than while-true: a list whose facts all fail to make a
    // question would otherwise spin forever.
    final attempts = wanted * 4;
    for (var i = 0; i < attempts && out.length < wanted; i++) {
      if (at >= deck.length) {
        deck = <LifeFact>[...usable]..shuffle(random);
        at = 0;
      }
      final question = questionFor(deck[at], usable, random);
      at++;
      if (question != null) out.add(question);
    }
    return out;
  }

  /// How many of the facts can actually be asked. Shown in the editor so a
  /// family knows whether they have done enough yet.
  static int playableCount(List<LifeFact> facts) {
    final random = Random(1);
    var n = 0;
    for (final fact in facts) {
      if (questionFor(fact, facts, random) != null) n++;
    }
    return n;
  }

  /// Fewer than this and a round is the same few questions over and over,
  /// which reads as the app being broken rather than as a short game.
  static const int minimumFacts = 5;

  static List<String> _nearNumbers(
    String answer,
    List<int> offsets, {
    required int floor,
    required int ceiling,
  }) {
    final base = int.tryParse(_asciiDigits(answer).trim());
    if (base == null) return const <String>[];
    final out = <String>[];
    for (final offset in offsets) {
      final value = base + offset;
      if (value < floor || value > ceiling) continue;
      out.add(value.toString());
    }
    return out;
  }

  /// Devanagari digits typed instead of Latin ones still parse as a year.
  static String _asciiDigits(String raw) {
    const zero = 0x0966; // DEVANAGARI DIGIT ZERO
    final buffer = StringBuffer();
    for (final unit in raw.runes) {
      if (unit >= zero && unit <= zero + 9) {
        buffer.write(unit - zero);
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }

  static String _key(String raw) =>
      raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}

extension on String {
  /// Length in characters the reader sees. Devanagari matras are separate
  /// code units, so a plain .length overstates how wide a word looks; this is
  /// still an approximation, but a far closer one for comparing two Hindi
  /// words than counting code units.
  int get visibleLength {
    var n = 0;
    for (final rune in runes) {
      // Combining marks: matras, nukta, virama, candrabindu, anusvara.
      final isMark = (rune >= 0x0900 && rune <= 0x0903) ||
          rune == 0x093C ||
          (rune >= 0x093E && rune <= 0x094D) ||
          (rune >= 0x0951 && rune <= 0x0957) ||
          (rune >= 0x0962 && rune <= 0x0963);
      if (!isMark) n++;
    }
    return n;
  }
}
