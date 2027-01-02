import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../data/life_fact.dart';

/// The facts a family has filled in about the person who plays.
///
/// Stored as one JSON string in a plain Hive box, the same way the name, the
/// theme and the locale are. A box of typed objects would want a generated
/// Hive adapter and the generator cannot be run from here; a single string
/// needs no adapter, and the list is tens of short rows rather than
/// thousands, so reading and writing it whole costs nothing worth saving.
///
/// Hand-rolled [NotifierProvider] rather than the @riverpod annotation used
/// elsewhere, for the same reason: the annotation generates a .g.dart file.
final lifeStoryProvider =
    NotifierProvider<LifeStoryNotifier, List<LifeFact>>(LifeStoryNotifier.new);

class LifeStoryNotifier extends Notifier<List<LifeFact>> {
  static const String _boxName = 'life_story';
  static const String _factsKey = 'facts';

  /// Long enough for a life, short enough that the editor stays a list
  /// somebody can scroll.
  static const int maxFacts = 120;

  static Box? _cachedBox;

  static Future<Box> _getBox() async {
    if (_cachedBox != null && _cachedBox!.isOpen) return _cachedBox!;
    _cachedBox = await Hive.openBox(_boxName);
    return _cachedBox!;
  }

  static Future<void>? _loading;

  /// Completes once the facts have been read off disk.
  ///
  /// The game needs this. Without it the first tap shows "nothing here yet"
  /// for the moment the box takes to open, and a family who spent an evening
  /// filling this in would see their work missing before it appeared.
  static Future<void> get ready => _loading ?? Future<void>.value();

  @override
  List<LifeFact> build() {
    _loading ??= _load();
    return const <LifeFact>[];
  }

  Future<void> _load() async {
    try {
      final box = await _getBox();
      final saved = box.get(_factsKey);
      if (saved is! String || saved.isEmpty) return;
      final decoded = jsonDecode(saved);
      if (decoded is! List) return;
      final facts = <LifeFact>[];
      for (final row in decoded) {
        final fact = LifeFact.fromJson(row);
        if (fact != null) facts.add(fact);
      }
      state = facts;
    } catch (_) {
      // A list that will not load leaves the game showing its empty state,
      // which offers to fill it in. Better than failing to start.
    }
  }

  Future<void> _persist(List<LifeFact> facts) async {
    state = facts;
    try {
      final box = await _getBox();
      await box.put(
          _factsKey, jsonEncode(facts.map((f) => f.toJson()).toList()));
    } catch (_) {
      // Kept for this session even if it could not be written.
    }
  }

  /// Ids are made here rather than by the caller, so two facts added quickly
  /// cannot collide.
  String _newId() {
    final stamp = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    var id = stamp;
    var n = 0;
    while (state.any((f) => f.id == id)) {
      n++;
      id = '$stamp-$n';
    }
    return id;
  }

  /// True when the fact was stored.
  ///
  /// Refuses a question already in the list, which matters more than it
  /// sounds: a family with two sons who add "your son's name" twice would
  /// give the game one question with two different right answers, and it
  /// would mark one of them wrong. Blocked here rather than in the editor, so
  /// no path into the list can produce it. Two sons are written as two
  /// questions -- eldest and youngest -- through "write your own".
  Future<bool> add({
    required String prompt,
    required String answer,
    String note = '',
    String pool = '',
    List<String> distractors = const <String>[],
  }) async {
    if (state.length >= maxFacts) return false;
    if (prompt.trim().isEmpty || answer.trim().isEmpty) return false;
    if (hasPrompt(prompt)) return false;
    final fact = LifeFact(
      id: _newId(),
      prompt: prompt.trim(),
      answer: answer.trim(),
      note: note.trim(),
      pool: pool.trim(),
      distractors: distractors,
    );
    await _persist(<LifeFact>[...state, fact]);
    return true;
  }

  /// Whether a question is already in the list, however it was capitalised
  /// or spaced when it was typed.
  bool hasPrompt(String prompt) {
    final key = _key(prompt);
    return state.any((f) => _key(f.prompt) == key);
  }

  Future<void> update(LifeFact changed) async {
    if (changed.prompt.trim().isEmpty || changed.answer.trim().isEmpty) return;
    await _persist(<LifeFact>[
      for (final f in state) if (f.id == changed.id) changed else f,
    ]);
  }

  Future<void> remove(String id) async {
    await _persist(state.where((f) => f.id != id).toList());
  }

  Future<void> clear() async => _persist(const <LifeFact>[]);

  /// Everything as one line of text, for sending to another phone.
  String export() => LifeFact.encodeAll(state);

  /// Reads an export. Returns how many facts were taken, or null when the
  /// text held nothing recognisable.
  ///
  /// Facts already here with the same question and answer are not added
  /// again, so importing the same message twice does not double the list --
  /// a thing that will happen, because the message sits in a chat and is easy
  /// to tap twice.
  Future<int?> import(String text, {bool replace = false}) async {
    final incoming = LifeFact.decodeAll(text);
    if (incoming == null) return null;

    // Keyed on the question alone, not on the question and answer together.
    // Two answers to one question is the case that breaks the game, and an
    // import is exactly where it would arrive: two family members each fill
    // in a list, and both send it over.
    final seen = <String>{};
    final merged = <LifeFact>[];
    if (replace) {
      for (final fact in incoming) {
        if (merged.length >= maxFacts) break;
        final key = _key(fact.prompt);
        if (seen.contains(key)) continue;
        seen.add(key);
        merged.add(fact);
      }
      await _persist(merged);
      return merged.length;
    }

    seen.addAll(state.map((f) => _key(f.prompt)));
    merged.addAll(state);
    var added = 0;
    for (final fact in incoming) {
      if (merged.length >= maxFacts) break;
      final key = _key(fact.prompt);
      if (seen.contains(key)) continue;
      seen.add(key);
      // A fresh id, so two phones that both generated an id at the same
      // microsecond cannot collide on merge.
      merged.add(fact.copyWith().withId(_newIdAvoiding(merged)));
      added++;
    }
    await _persist(merged);
    return added;
  }

  String _newIdAvoiding(List<LifeFact> existing) {
    final stamp = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    var id = stamp;
    var n = 0;
    while (existing.any((f) => f.id == id)) {
      n++;
      id = '$stamp-$n';
    }
    return id;
  }

  static String _key(String raw) =>
      raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}

extension on LifeFact {
  LifeFact withId(String id) => LifeFact(
        id: id,
        prompt: prompt,
        answer: answer,
        note: note,
        distractors: distractors,
        pool: pool,
      );
}
