/// One multiple-choice question.
///
/// The bank is split across quiz_bank_*.dart files by subject, which keeps
/// each file reviewable and makes it obvious where to add more.
library;

import 'quiz_maths_hindi.dart';

class QuizQuestion {
  final String question;

  /// Always four. The screen reshuffles them on display, so the answer is
  /// never in a predictable position.
  final List<String> options;

  /// Index into [options].
  final int answer;

  /// 1 easy, 2 medium, 3 hard. A game draws five of each.
  final int difficulty;

  final String topic;

  /// Names a drawing in quiz_figures.dart, or null for a question that is
  /// all words.
  ///
  /// Optional on purpose. There is no code generator in this fork -- no
  /// build_runner, no freezed -- so a field can be added to a hand-written
  /// class like this one but not to a generated one. Being optional also
  /// means the three thousand questions that came before say nothing about
  /// figures and go on compiling untouched.
  final String? figure;

  /// The same question in Hindi, where it has been translated.
  ///
  /// One question carrying two scripts rather than two banks, for one
  /// reason above the rest: [answer] is an index into [options], so a
  /// separate Hindi bank would mean two lists that have to stay in the same
  /// order for ever, and the day they drifted the game would mark a right
  /// answer wrong without anything looking broken. Here the index cannot
  /// drift, because there is only one of it.
  ///
  /// [optionsHi], when given, is in the SAME ORDER as [options]. Null means
  /// this question has not been translated yet and is shown in English
  /// whatever the app's language -- which is most of the bank, and is
  /// honest: an English question is better than a bad Hindi one.
  final String? questionHi;

  final List<String>? optionsHi;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.difficulty,
    required this.topic,
    this.figure,
    this.questionHi,
    this.optionsHi,
  });

  /// The wording to show, given whether the app is running in Hindi.
  ///
  /// Falls back to English whenever a translation is missing, so a
  /// half-translated bank reads as a mix rather than as blanks.
  ///
  /// Two sources, checked in this order: [questionHi] written on the
  /// question itself, then the Maths table in quiz_maths_hindi.dart. The
  /// table exists so that 578 questions could be translated without editing
  /// a single line of the five bank files -- the banks hold three and a half
  /// thousand questions he is already playing, and a bulk rewrite of them to
  /// add one field each is a large risk for no gain. A field on the question
  /// still wins where both exist, so a hand translation always beats the
  /// table.
  String questionIn(bool hindi) {
    if (!hindi) return question;
    if (questionHi != null) return questionHi!;
    return quizMathsHindi[question] ?? question;
  }

  /// The options to show, in the order [answer] indexes.
  ///
  /// The length is checked rather than trusted: a translation with the
  /// wrong number of options would otherwise throw on a range error, or
  /// worse, quietly point [answer] at the wrong one.
  List<String> optionsIn(bool hindi) =>
      hindi && optionsHi != null && optionsHi!.length == options.length
          ? optionsHi!
          : options;
}
