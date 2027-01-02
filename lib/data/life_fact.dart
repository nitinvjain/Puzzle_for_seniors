import 'dart:convert';

/// One thing a family knows about the person who will be asked it.
///
/// The answers to this game are not written by the player. They are filled in
/// once by whoever knows them -- a son, a daughter, a wife -- and the app then
/// asks the player about his own life and tells him, warmly, what the answer
/// was.
///
/// That division matters more than it looks. Asking a person with dementia to
/// supply an answer and then asking for it back later is a delayed-recall
/// test, which is the clinical instrument for measuring exactly the faculty
/// the illness takes. Vascular dementia preserves remote memory: the village,
/// the wife's name, the subject taught for forty years. So the facts come from
/// the family, the questions come from the facts, and the player is asked only
/// about the part of his life he still holds whole.
class LifeFact {
  /// Stable across edits, so a fact can be changed without the list
  /// reordering under whoever is editing it.
  final String id;

  /// Shown large. "आप किस गाँव से हैं?"
  final String prompt;

  /// The true answer. "बावली"
  final String answer;

  /// A quiet word under the prompt saying what kind of thing is being asked
  /// -- गाँव, परिवार, काम. May be empty.
  final String note;

  /// Three wrong answers, where the family wanted to choose them. Empty means
  /// the game draws its own from [pool] and from the other facts, which is
  /// what happens for almost every fact.
  final List<String> distractors;

  /// Names the kind of thing the answer is, so wrong answers can be drawn
  /// that are the same kind: a place against places, a name against names, a
  /// year against years. Empty draws from every other answer instead.
  final String pool;

  const LifeFact({
    required this.id,
    required this.prompt,
    required this.answer,
    this.note = '',
    this.distractors = const <String>[],
    this.pool = '',
  });

  LifeFact copyWith({
    String? prompt,
    String? answer,
    String? note,
    List<String>? distractors,
    String? pool,
  }) {
    return LifeFact(
      id: id,
      prompt: prompt ?? this.prompt,
      answer: answer ?? this.answer,
      note: note ?? this.note,
      distractors: distractors ?? this.distractors,
      pool: pool ?? this.pool,
    );
  }

  /// Short keys, because the whole list is exported as text for the family to
  /// send from one phone to another and a long blob is a worse paste.
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'i': id,
      'q': prompt,
      'a': answer,
    };
    if (note.isNotEmpty) map['n'] = note;
    if (pool.isNotEmpty) map['p'] = pool;
    if (distractors.isNotEmpty) map['d'] = distractors;
    return map;
  }

  /// Returns null for anything that is not a usable fact, so a damaged or
  /// hand-edited export loses the bad rows rather than the whole file.
  static LifeFact? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final id = raw['i'];
    final prompt = raw['q'];
    final answer = raw['a'];
    if (id is! String || prompt is! String || answer is! String) return null;
    if (id.trim().isEmpty) return null;
    if (prompt.trim().isEmpty || answer.trim().isEmpty) return null;

    final rawDistractors = raw['d'];
    final distractors = <String>[];
    if (rawDistractors is List) {
      for (final d in rawDistractors) {
        if (d is String && d.trim().isNotEmpty) distractors.add(d.trim());
      }
    }

    final note = raw['n'];
    final pool = raw['p'];
    return LifeFact(
      id: id.trim(),
      prompt: prompt.trim(),
      answer: answer.trim(),
      note: note is String ? note.trim() : '',
      distractors: distractors,
      pool: pool is String ? pool.trim() : '',
    );
  }

  /// The whole collection as one line of text, for moving between phones.
  ///
  /// Wrapped in markers so that a paste which picked up a stray word from the
  /// chat around it still imports: the reader looks for the markers rather
  /// than trusting the clipboard to be clean.
  static const String exportPrefix = 'FURSATGANJ-LIFE-1:';
  static const String exportSuffix = ':END';

  static String encodeAll(List<LifeFact> facts) {
    final payload = jsonEncode(facts.map((f) => f.toJson()).toList());
    return '$exportPrefix$payload$exportSuffix';
  }

  /// Returns null when nothing recognisable is in [text]; an empty list is a
  /// valid result only for an export that genuinely held no facts.
  static List<LifeFact>? decodeAll(String text) {
    final start = text.indexOf(exportPrefix);
    if (start < 0) return null;
    final from = start + exportPrefix.length;
    final end = text.indexOf(exportSuffix, from);
    if (end < 0) return null;

    try {
      final decoded = jsonDecode(text.substring(from, end));
      if (decoded is! List) return null;
      final facts = <LifeFact>[];
      for (final row in decoded) {
        final fact = LifeFact.fromJson(row);
        if (fact != null) facts.add(fact);
      }
      return facts;
    } catch (_) {
      return null;
    }
  }
}
