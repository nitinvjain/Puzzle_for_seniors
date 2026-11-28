import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_mode.dart';
import '../../../../config/senior_strings.dart';
import '../../../../providers/user_providers.dart';
import '../../../../config/rewards.dart';
import '../../../../utils/design_system.dart';
import '../../../../utils/haptic_feedback.dart';
import '../../../../utils/speech.dart';
import '../../../../widgets/game_completion_dialog.dart';
import '../../../../widgets/tangible.dart';
import '../../../core/juice/game_scaffold.dart';
import 'quiz_figures.dart';
import 'quiz_ladder_questions.dart';

/// A fifteen-rung prize ladder, in the shape everyone in India already knows.
/// The money is imaginary; the point is the climb.
const List<int> _prizes = [
  1000, 2000, 3000, 5000, 10000, // ₹10,000 guaranteed
  20000, 40000, 80000, 160000, 320000, // ₹3,20,000 guaranteed
  640000, 1250000, 2500000, 5000000, 10000000,
];

/// Rungs you cannot fall below once passed, as indices into [_prizes].
const Set<int> _safeRungs = {4, 9};

/// Groups digits the Indian way — 1,00,00,000 rather than 10,000,000: three
/// digits at the end, then pairs.
String formatIndianNumber(int value) {
  final digits = value.toString();
  if (digits.length <= 3) return digits;
  final lastThree = digits.substring(digits.length - 3);
  var remaining = digits.substring(0, digits.length - 3);
  final groups = <String>[];
  while (remaining.length > 2) {
    groups.insert(0, remaining.substring(remaining.length - 2));
    remaining = remaining.substring(0, remaining.length - 2);
  }
  if (remaining.isNotEmpty) groups.insert(0, remaining);
  return '${groups.join(',')},$lastThree';
}

/// Hands out questions so the player works through the bank before meeting
/// one again.
///
/// Drawing a fresh random five each game sounds like enough variety, but it
/// is not: with five hard questions drawn from two hundred, a repeat turns up
/// after about three games however big the bank gets. Growing the bank from
/// 117 questions to over a thousand would have been nearly invisible. So
/// instead each difficulty keeps a shuffled queue, and a game takes the next
/// few from the front. Every question in the bank is asked once before any is
/// asked twice -- around sixty-seven games at fifteen questions each.
///
/// The queues are static so they survive leaving the game and coming back.
/// They start afresh when the app restarts, which is fine: a new shuffle is
/// not a repeat.
class _QuestionPool {
  _QuestionPool._();

  static final Map<int, List<QuizQuestion>> _queues = {};
  static final Random _rng = Random();

  static List<QuizQuestion> _shuffledPool(int difficulty) =>
      quizQuestions.where((q) => q.difficulty == difficulty).toList()
        ..shuffle(_rng);

  /// Most questions of one topic allowed in a block of five.
  ///
  /// Maths is between a third and two fifths of the bank at every difficulty,
  /// so a blind shuffle regularly dealt three, four or five maths questions
  /// in a row and the round felt like an arithmetic test with a few other
  /// things in it. The cap is what stops the clustering; it barely changes
  /// how much maths comes up overall.
  static const int _maxPerTopic = 2;

  /// Two questions are "the same shape" if they open with the same few words.
  ///
  /// The bank has families of near-identical questions -- several "Working
  /// strictly from left to right, what is ...", several "Which spice is
  /// called ... in Hindi?" -- and two of a family in one round is what reads
  /// as repetitive even when the answers differ. Comparing openings is crude
  /// but it catches exactly those families.
  static String _shape(QuizQuestion q) =>
      q.question.toLowerCase().split(' ').take(5).join(' ');

  /// [avoidShapes] is shared across the three blocks of a round so a family
  /// of near-identical questions cannot slip in once either side of the seam
  /// between difficulties. Shapes drawn are added to it.
  /// Deliberately does NOT prefer questions that have been translated.
  ///
  /// I built that preference and then simulated four hundred rounds against
  /// it, and it has to be recorded here so nobody adds it again. It raised
  /// the Hindi share of a round from 2.75 of 15 to 3.49, which is small,
  /// and it bought that at a price: taking the translated questions first
  /// drains them out of the queue, and the queue's promise is that every
  /// question is asked once before any is asked twice. So the Hindi ones
  /// bunch into early rounds and then run out -- 33 rounds in 400 came up
  /// with no Hindi at all, against 11 without the preference. Long English
  /// droughts after a Hindi start are worse than an even scattering.
  ///
  /// The real ceiling is the cap below, not the selection: maths is held to
  /// two per block of five, so maths alone can never fill more than six of
  /// fifteen however much of it is translated. The way to a Hindi quiz is to
  /// translate the other topics, not to bias the draw.
  static List<QuizQuestion> take(
    int difficulty,
    int count, {
    Set<String>? avoidShapes,
  }) {
    final queue = _queues.putIfAbsent(difficulty, () => _shuffledPool(difficulty));

    if (queue.length < count * 4) {
      // Refill, keeping whatever is left at the front and leaving those out of
      // the new shuffle, so the queue holds each question exactly once and a
      // single round can never draw the same question twice.
      //
      // Refilled early -- at four times the draw rather than at the draw --
      // because passing over a question now leaves it in the queue, so the
      // tail needs enough in it to choose from.
      final leftover = List<QuizQuestion>.of(queue);
      final refill = _shuffledPool(difficulty)
        ..removeWhere((q) => leftover.contains(q));
      queue
        ..clear()
        ..addAll(leftover)
        ..addAll(refill);
    }

    final drawn = <QuizQuestion>[];
    final perTopic = <String, int>{};
    final shapes = avoidShapes ?? <String>{};

    // Walk the queue taking what fits the quotas. Anything passed over stays
    // where it is and will be taken by a later round, so the bank is still
    // worked through evenly rather than leaving topics stranded.
    int i = 0;
    while (drawn.length < count && i < queue.length) {
      final q = queue[i];
      final topicCount = perTopic[q.topic] ?? 0;
      if (topicCount < _maxPerTopic && shapes.add(_shape(q))) {
        perTopic[q.topic] = topicCount + 1;
        drawn.add(q);
        queue.removeAt(i);
      } else {
        i++;
      }
    }

    // A bank thin enough that the quotas cannot be met still has to produce a
    // full round; variety is worth less than a game that works.
    while (drawn.length < count && queue.isNotEmpty) {
      drawn.add(queue.removeAt(0));
    }
    return drawn;
  }

  /// Takes one question of [difficulty] whose topic is in [topics], removing
  /// it from the queue so it is not dealt twice.
  ///
  /// Returns null when the queue holds none left this pass. That is the
  /// right answer rather than a failure: forcing one would mean repeating a
  /// question the player has already had, and the queue refills on its own.
  static QuizQuestion? takeTopic(int difficulty, Set<String> topics) {
    final queue =
        _queues.putIfAbsent(difficulty, () => _shuffledPool(difficulty));
    final at = queue.indexWhere((q) => topics.contains(q.topic));
    return at == -1 ? null : queue.removeAt(at);
  }

  /// Puts a question back, so a swap costs nothing.
  ///
  /// It goes to the end rather than where it came from: the queue's promise
  /// is that every question is asked once before any is asked twice, and
  /// the end is the one place that keeps that true.
  static void giveBack(QuizQuestion question) {
    _queues[question.difficulty]?.add(question);
  }

  /// Reorders a block so that neighbours are of different topics where it can
  /// manage it, given what came immediately before.
  ///
  /// The cap above limits how many of a topic a block holds; this decides the
  /// order they are asked in, so two maths questions in a block are not asked
  /// back to back.
  static List<QuizQuestion> spread(List<QuizQuestion> block, String? previous) {
    final remaining = List<QuizQuestion>.of(block);
    final out = <QuizQuestion>[];
    String? last = previous;
    while (remaining.isNotEmpty) {
      final next = remaining.indexWhere((q) => q.topic != last);
      final pick = remaining.removeAt(next == -1 ? 0 : next);
      out.add(pick);
      last = pick.topic;
    }
    return out;
  }
}

class QuizLadderScreen extends ConsumerStatefulWidget {
  const QuizLadderScreen({super.key});

  @override
  ConsumerState<QuizLadderScreen> createState() => _QuizLadderScreenState();
}

class _QuizLadderScreenState extends ConsumerState<QuizLadderScreen> {
  final Random _random = Random();

  late List<QuizQuestion> _round;
  late List<int> _optionOrder; // display order of the current question
  int _rung = 0;
  int? _chosen;
  bool _revealed = false;

  /// Options already tried and found wrong on the question in hand.
  ///
  /// Only used when [SeniorMode.disableFailStates] is set, which is what
  /// turns a wrong answer from the end of the game into a wrong answer.
  final Set<int> _retired = {};
  bool _usedFiftyFifty = false;
  bool _usedPoll = false;
  bool _usedSwap = false;
  Set<int> _hidden = {};

  /// What the audience said, as a percentage per option. Null until asked.
  Map<int, int>? _poll;

  /// Bumped every time a game starts. A reveal that is still counting down
  /// when the game restarts belongs to a game that no longer exists, so it
  /// checks this before doing anything.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  @override
  void dispose() {
    // Otherwise the question keeps being read to an empty room after he has
    // left the game.
    SpeechUtil.stop();
    super.dispose();
  }

  void _startGame() {
    // Five easy, then five medium, then five hard: the ladder gets harder as
    // the prize money climbs, the way the television show does it.
    final round = <QuizQuestion>[];
    final shapes = <String>{};
    for (final level in [1, 2, 3]) {
      // Spread each block against whatever the previous block ended on, so
      // the seam between easy and medium is not two of the same topic.
      round.addAll(_QuestionPool.spread(
        _QuestionPool.take(level, 5, avoidShapes: shapes),
        round.isEmpty ? null : round.last.topic,
      ));
    }
    _ensureHomeQuestion(round);
    SpeechUtil.stop();
    setState(() {
      _round = round;
      _rung = 0;
      _usedFiftyFifty = false;
      _usedPoll = false;
      _usedSwap = false;
      _generation++;
      _prepareQuestion();
    });
  }

  /// The three topics written for him: his faith, his trade, his village.
  static const Set<String> homeTopics = {'Jain Dharma', 'Teaching', 'Baraut'};

  /// Makes sure at least one question in the round is about his own ground.
  ///
  /// Those hundred questions are the ones most worth his meeting, and left
  /// to chance they are not met: against a bank of 3,722 they come up about
  /// once every other game. The arithmetic is unkind -- 58 of them sit at
  /// the first level among 888 questions, which is one in fifteen, so a
  /// block of five easy questions carries one about a third of the time.
  ///
  /// So if a round has drawn none, one is swapped in. It takes the place of
  /// a question at its own difficulty, which keeps the ladder climbing as it
  /// should, and the displaced question goes back to the queue rather than
  /// being thrown away.
  ///
  /// Nothing is forced. If the queue has no such question left this pass,
  /// the round stands as dealt: a repeat he recognises would cost more than
  /// a round without Baoli in it.
  void _ensureHomeQuestion(List<QuizQuestion> round) {
    if (round.any((q) => homeTopics.contains(q.topic))) return;
    for (final level in [1, 2, 3]) {
      final fresh = _QuestionPool.takeTopic(level, homeTopics);
      if (fresh == null) continue;
      final first = (level - 1) * 5;
      if (first >= round.length) {
        _QuestionPool.giveBack(fresh);
        continue;
      }
      final span = min(5, round.length - first);
      final at = first + _random.nextInt(span);
      _QuestionPool.giveBack(round[at]);
      round[at] = fresh;
      return;
    }
  }

  /// How many rungs this game has.
  ///
  /// The ladder is fifteen prizes long and the round is built to match. Taking
  /// the smaller of the two means that if a bank were ever edited down to
  /// fewer than five questions at some difficulty, the game would simply be
  /// shorter instead of running off the end of the list.
  int get _rungs => min(_round.length, _prizes.length);

  /// Reads the question and its four options aloud.
  ///
  /// Called when a question appears rather than only on request. He will not
  /// reliably remember that a speaker button exists -- remembering a new
  /// control is exactly the kind of new learning that has gone -- so the
  /// voice has to offer itself. The button is there to hear it again.
  ///
  /// The options are read in the order they are shown, with their letters,
  /// so what he hears and what he sees agree.
  void _speakQuestion() {
    if (!mounted) return;
    final s = SeniorStrings.of(context);
    final q = _question;
    final shown = q.optionsIn(s.hindi);
    final spoken = s.spokenQuestion(
      q.questionIn(s.hindi),
      [for (final i in _optionOrder) shown[i]],
    );
    // No language named: the voice is chosen from the question's own script.
    // The interface is Hindi, the bank is still mostly English, and those
    // are two different questions.
    SpeechUtil.say(spoken);
  }

  void _prepareQuestion() {
    _chosen = null;
    _revealed = false;
    _retired.clear();
    _hidden = {};
    _poll = null;
    _optionOrder = [0, 1, 2, 3]..shuffle(_random);

    // Deferred to after the frame, for two reasons. Localizations are read
    // to decide which language to speak, and they are not reliably in place
    // while the first frame is still being built; and the generation guard
    // means a question abandoned by Start again never speaks over the one
    // that replaced it.
    final generation = _generation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || generation != _generation) return;
      _speakQuestion();
    });
  }

  QuizQuestion get _question => _round[_rung];

  /// The amount already banked if the player stops or slips here.
  int get _guaranteed {
    var won = 0;
    for (final rung in _safeRungs) {
      // Take the highest safe rung passed, not the last one looked at: a set
      // has no promised iteration order, so comparing is what makes this
      // right rather than luck.
      if (_rung > rung && _prizes[rung] > won) won = _prizes[rung];
    }
    return won;
  }

  void _useFiftyFifty() {
    if (_usedFiftyFifty || _revealed) return;
    final wrong = [for (var i = 0; i < 4; i++) if (i != _question.answer) i]
      ..shuffle(_random);
    setState(() {
      _usedFiftyFifty = true;
      _hidden = wrong.take(2).toSet();
    });
  }

  /// Ask the audience.
  ///
  /// The audience is mostly right, and deliberately so. On the television
  /// show the poll is a clue to weigh up; here it is help, and a poll that
  /// pointed the wrong way would be a trap dressed as a kindness.
  ///
  /// The share given to the right answer always starts above half, and
  /// everything left over is divided among the others -- so no wrong answer
  /// can come out with the tallest bar, whatever the dice do. That is the
  /// property worth having, and it falls out of the arithmetic rather than
  /// being checked for afterwards.
  void _usePoll() {
    if (_usedPoll || _revealed) return;
    final visible = [for (var i = 0; i < 4; i++) if (!_hidden.contains(i)) i];
    final correct = _question.answer;

    // Higher when the 50:50 has already narrowed it to two: a near-even
    // split between two options says nothing at all.
    final top = visible.length <= 2
        ? 64 + _random.nextInt(17)
        : 52 + _random.nextInt(23);

    final share = <int, int>{correct: top};
    var left = 100 - top;
    final others = [for (final i in visible) if (i != correct) i]
      ..shuffle(_random);
    for (var k = 0; k < others.length; k++) {
      final give = k == others.length - 1 ? left : _random.nextInt(left + 1);
      share[others[k]] = give;
      left -= give;
    }
    setState(() {
      _usedPoll = true;
      _poll = share;
    });
  }

  /// Put this question back and take another of the same level.
  ///
  /// If the 50:50 has already been spent, it is spent again on the new
  /// question rather than lost. He cannot un-use a lifeline, and taking one
  /// away for using another would be a penalty -- which this build does not
  /// do.
  void _useSwap() {
    if (_usedSwap || _revealed) return;
    // Keyed on the figure as well as the wording. Twelve clock questions
    // all read "What time does the clock show?" and differ only in the
    // picture, so comparing the text alone would have the swap reject a
    // perfectly good question as one already in play -- and if all eight
    // candidates were clocks, the button would silently do nothing.
    String key(QuizQuestion q) => '${q.question}|${q.figure ?? ''}';
    final inPlay = {for (final q in _round) key(q)};
    final candidates = _QuestionPool.take(_question.difficulty, 8);
    QuizQuestion? fresh;
    for (final candidate in candidates) {
      if (!inPlay.contains(key(candidate))) {
        fresh = candidate;
        break;
      }
    }
    if (fresh == null) return; // nothing new to offer; the button does nothing
    setState(() {
      _usedSwap = true;
      _round[_rung] = fresh!;
      _prepareQuestion();
      if (_usedFiftyFifty) {
        final wrong = [
          for (var i = 0; i < 4; i++) if (i != _round[_rung].answer) i
        ]..shuffle(_random);
        _hidden = wrong.take(2).toSet();
      }
    });
  }

  void _answer(int index) {
    if (_revealed || _retired.contains(index)) return;
    setState(() {
      _chosen = index;
      _revealed = true;
    });

    final generation = _generation;
    final correct = index == _question.answer;
    if (correct) {
      HapticFeedbackUtil.success();
      // Every right answer pays, not just reaching the top of the ladder.
      ref
          .read(gameStreakNotifierProvider.notifier)
          .awardStage('quiz_ladder', xpAmount: Rewards.pointsPerStage);
      Future.delayed(const Duration(milliseconds: 1100), () {
        if (!mounted || generation != _generation) return;
        if (_rung >= _rungs - 1) {
          _finish(won: _prizes[_rungs - 1], perfect: true);
        } else {
          setState(() {
            _rung++;
            _prepareQuestion();
          });
        }
      });
    } else if (SeniorMode.disableFailStates) {
      // The standing brief says a wrong answer should simply not advance.
      // This game was the one place that did not honour it: a single wrong
      // tap at rung six ended the round, and with it any chance of reaching
      // the questions about his own village further up the ladder.
      //
      // So the tap now costs the option rather than the game. It turns red,
      // goes out of play, and the question stays. He can try again until he
      // has it, which is errorless learning rather than examination -- and
      // the worst case, four taps, still ends with him right.
      HapticFeedbackUtil.error();
      Future.delayed(const Duration(milliseconds: 900), () {
        if (!mounted || generation != _generation) return;
        setState(() {
          _retired.add(index);
          _chosen = null;
          _revealed = false;
        });
      });
    } else {
      HapticFeedbackUtil.error();
      Future.delayed(const Duration(milliseconds: 1600), () {
        if (!mounted || generation != _generation) return;
        _finish(won: _guaranteed, perfect: false);
      });
    }
  }

  void _finish({required int won, required bool perfect}) {
    if (perfect) {
      ref.read(gameStreakNotifierProvider.notifier).completeGame('quiz_ladder');
    }
    final s = SeniorStrings.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => GameCompletionDialog(
        // The game's own name, so the heading says where he is rather than
        // how he did. How he did is the line underneath.
        title: s.quizTitle,
        message: perfect
            ? s.allRight(_rungs, formatIndianNumber(won))
            : (won > 0 ? s.takeHome(formatIndianNumber(won)) : s.noPrize),
        onHome: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
        onPlayAgain: () {
          Navigator.of(context).pop();
          _startGame();
        },
      ),
    );
  }

  // --- rendering -----------------------------------------------------------

  Color _optionColor(int index, ColorScheme scheme) {
    // A retired option keeps a wash of its red so he can see at a glance
    // which ones he has already been through, without it shouting as loudly
    // as the answer he has just this moment got wrong.
    if (_retired.contains(index) && !_revealed) {
      return Color.alphaBlend(
        DesignSystem.error.withValues(alpha: 0.22),
        scheme.surface,
      );
    }
    if (!_revealed) return scheme.surface;
    if (index == _question.answer) return DesignSystem.success;
    if (index == _chosen) return DesignSystem.error;
    return scheme.surface;
  }

  /// One answer button.
  ///
  /// [index] is the position in the question's own options list, which is what
  /// decides the text and the right answer. [position] is where the button
  /// sits on screen, which is what decides its letter: the options are shown
  /// in a shuffled order, so taking the letter from [index] would label them
  /// out of sequence -- C above A above D -- and after the 50:50 would leave
  /// two letters with a gap between them.
  Widget _buildOption(
    int index,
    int position,
    QuizQuestion q,
    ColorScheme scheme,
  ) {
    final highlighted =
        _revealed && (index == _question.answer || index == _chosen);
    final share = _poll?[index];

    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: TangibleButton(
        color: _optionColor(index, scheme),
        radius: DesignSystem.radiusMD,
        // Deliberately always non-null. TangibleButton paints a disabled
        // button in a faded surface colour and ignores the colour passed to
        // it, which would throw away the green and the red at the exact
        // moment they matter. _answer ignores taps once the answer is shown,
        // so leaving this live costs nothing.
        onTap: () => _answer(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: DesignSystem.spaceSM,
            horizontal: DesignSystem.spaceXS,
          ),
          child: Row(
            children: [
              Text(
                '${String.fromCharCode(65 + position)}.  ',
                style: TextStyle(
                  fontSize: DesignSystem.fontSizeMD,
                  fontWeight: FontWeight.w900,
                  color: highlighted
                      ? Colors.white
                      : scheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      q.optionsIn(SeniorStrings.of(context).hindi)[index],
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeMD,
                        fontWeight: FontWeight.w700,
                        color: highlighted ? Colors.white : scheme.onSurface,
                      ),
                    ),
                    if (share != null) ...[
                      const SizedBox(height: 6),
                      // The bar and the number together. The number alone is
                      // a thing to read and compare; the bar is a thing to
                      // see, and seeing which is longest is the whole point
                      // of asking the audience.
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: share / 100.0,
                                minHeight: 10,
                                backgroundColor: (highlighted
                                        ? Colors.white
                                        : scheme.onSurface)
                                    .withValues(alpha: 0.15),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  highlighted
                                      ? Colors.white
                                      : DesignSystem.gamePurple,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: DesignSystem.spaceSM),
                          Text(
                            '$share%',
                            style: TextStyle(
                              fontSize: DesignSystem.fontSizeSM,
                              fontWeight: FontWeight.w900,
                              color: highlighted
                                  ? Colors.white
                                  : scheme.onSurface.withValues(alpha: 0.75),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// One lifeline button.
  ///
  /// A spent lifeline fades to the surface colour and keeps its icon. It is
  /// not crossed out and it does not say "no lifelines left": nothing is
  /// lost by using one, there is no penalty anywhere in this build, and a
  /// red cross would say otherwise.
  Widget _lifeline({
    required ColorScheme scheme,
    required IconData icon,
    required String label,
    required bool used,
    required Color colour,
    required VoidCallback onTap,
  }) {
    final live = !used && !_revealed;
    return TangibleButton(
      color: live ? colour : scheme.surface,
      radius: DesignSystem.radiusMD,
      semanticsLabel: label,
      onTap: live ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: DesignSystem.spaceSM),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 26,
                color: live
                    ? Colors.white
                    : scheme.onSurface.withValues(alpha: 0.45)),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              // Hindi sets these labels wider than English -- नया सवाल
              // against "New one" -- and Android's Devanagari font is wider
              // again than the one I could check against here. An ellipsis
              // degrades gracefully; the default clip would cut a glyph in
              // half, which looks like a fault rather than a long word.
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: DesignSystem.fontSize2XS,
                fontWeight: FontWeight.w900,
                color: live
                    ? Colors.white
                    : scheme.onSurface.withValues(alpha: 0.45),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);
    final q = _question;

    // The options in the order they will be shown, with anything the 50:50
    // removed already dropped, so the A-D labels can follow the rows.
    final visible = [
      for (final index in _optionOrder)
        if (!_hidden.contains(index)) index,
    ];

    return GameScaffold(
      title: s.quizTitle,
      subtitle: s.quizSubtitle,
      actions: [
        // Hearing it again, rather than hearing it at all: the question
        // speaks itself when it appears. This is for the second time of
        // asking, which for him is the common case.
        IconButton(
          icon: const Icon(Icons.volume_up_rounded),
          tooltip: s.sayItAgain,
          onPressed: _speakQuestion,
        ),
        IconButton(
          icon: const Icon(Icons.refresh_rounded),
          tooltip: s.startAgain,
          onPressed: _startGame,
        ),
      ],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.spaceMD),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Where we are on the ladder.
              TangibleContainer(
                radius: DesignSystem.radiusMD,
                padding: const EdgeInsets.all(DesignSystem.spaceMD),
                child: Column(
                  children: [
                    Text(
                      s.questionCount(_rung + 1, _rungs),
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeSM,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spaceXS),
                    Text(
                      s.playingFor(formatIndianNumber(_prizes[_rung])),
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeXL,
                        fontWeight: FontWeight.w900,
                        color: DesignSystem.accentAmber,
                      ),
                    ),
                    if (_guaranteed > 0) ...[
                      const SizedBox(height: DesignSystem.spaceXS),
                      Text(
                        s.guaranteedSoFar(formatIndianNumber(_guaranteed)),
                        style: TextStyle(
                          fontSize: DesignSystem.fontSizeSM,
                          fontWeight: FontWeight.w600,
                          color: DesignSystem.success,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: DesignSystem.spaceLG),

              // The question.
              Text(
                s.topicLabel(q.topic),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: DesignSystem.fontSize2XS,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(height: DesignSystem.spaceSM),
              Text(
                q.questionIn(s.hindi),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: DesignSystem.fontSizeLG,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                  color: scheme.onSurface,
                ),
              ),

              // The picture, for the questions that have one.
              //
              // Below the words rather than above them, so the order of
              // reading is the order of thinking: what is being asked,
              // then the thing it is asked about, then the four answers.
              //
              // The body is already a scrolling column, so a figure cannot
              // overflow the screen -- on a telephone it can push the
              // answer buttons below the fold, which is why it is capped
              // rather than sized to the screen. On the eleven-inch tablet
              // he actually plays on, everything fits at once.
              if (q.figure != null && hasQuizFigure(q.figure!)) ...[
                const SizedBox(height: DesignSystem.spaceMD),
                Center(child: QuizFigure(q.figure!)),
              ],
              const SizedBox(height: DesignSystem.spaceLG),

              // Options, in a shuffled order so the answer is not always in
              // the same place. The letters follow the rows, not the
              // underlying order, so they always read A, B, C, D downwards.
              for (var position = 0; position < visible.length; position++)
                _buildOption(visible[position], position, q, scheme),

              const SizedBox(height: DesignSystem.spaceMD),
              // Three lifelines, side by side and labelled with one word
              // each. They were one wide button carrying a sentence; three
              // sentences would be three things to read before he can
              // answer, and an icon with a single word is less to hold at
              // once than a line of explanation.
              Row(
                children: [
                  Expanded(
                    child: _lifeline(
                      scheme: scheme,
                      icon: Icons.call_split_rounded,
                      label: s.lifelineFifty,
                      used: _usedFiftyFifty,
                      colour: DesignSystem.gamePurple,
                      onTap: _useFiftyFifty,
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spaceSM),
                  Expanded(
                    child: _lifeline(
                      scheme: scheme,
                      icon: Icons.groups_rounded,
                      label: s.lifelineAudience,
                      used: _usedPoll,
                      colour: DesignSystem.gameTeal,
                      onTap: _usePoll,
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spaceSM),
                  Expanded(
                    child: _lifeline(
                      scheme: scheme,
                      icon: Icons.autorenew_rounded,
                      label: s.lifelineSwap,
                      used: _usedSwap,
                      colour: DesignSystem.gameOrange,
                      onTap: _useSwap,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DesignSystem.spaceLG),
            ],
          ),
        ),
      ),
    );
  }
}
