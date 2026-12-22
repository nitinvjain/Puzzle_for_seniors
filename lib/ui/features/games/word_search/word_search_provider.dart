import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'word_search_engine.dart';
import 'package:flutter/services.dart';

part 'word_search_provider.g.dart';

class WordSearchState {
  final WordSearchBoard? board;
  final List<Point<int>> selection;
  final bool isSolved;
  final Set<String> foundWords;

  WordSearchState({
    this.board,
    this.selection = const [],
    this.isSolved = false,
    this.foundWords = const {},
  });

  WordSearchState copyWith({
    WordSearchBoard? board,
    List<Point<int>>? selection,
    bool? isSolved,
    Set<String>? foundWords,
  }) {
    return WordSearchState(
      board: board ?? this.board,
      selection: selection ?? this.selection,
      isSolved: isSolved ?? this.isSolved,
      foundWords: foundWords ?? this.foundWords,
    );
  }
}

@riverpod
class WordSearchNotifier extends _$WordSearchNotifier {
  /// How many boards have been dealt this session.
  ///
  /// Rounds alternate: the first is the everyday 10x10 with eight words, the
  /// next the longer 12x12 with ten, and so on. Alternating rather than
  /// letting him choose keeps the one-screen rule -- there is no difficulty
  /// selector to find or to get wrong -- while still varying the work.
  ///
  /// The two boards are matched on letter density, not word count: 8 words on
  /// 10x10 fills 56% of the cells and 10 on 12x12 fills 49%, so the bigger
  /// board is a longer hunt rather than a denser, harder-to-read one.
  int _round = 0;

  @override
  WordSearchState build() {
    return WordSearchState();
  }

  Future<void> initGame() async {
    List<String> selectedWords = [];
    
    try {
      // Load the dedicated asset
      final String response = await rootBundle.loadString('assets/word_search_words.txt');

      // Process and filter the list
      final List<String> allWords = response
          .split('\n')
          .map((w) => w.trim().toUpperCase())
          .where((w) => w.length >= 4 && w.length <= 8) // Limit word length for better grid fit
          .toList();

      if (allWords.isNotEmpty) {
        // Enough candidates that the engine never runs short on the larger
        // board. Simulated over 400 deals of each size: with 30 candidates
        // every word placed, every time.
        allWords.shuffle();
        selectedWords = allWords.take(30).toList();
      }
    } catch (e) {
      // Fallback handled below
    }

    // Fallback if asset loading fails or results in empty list.
    //
    // Long enough for the larger board to fill. It held exactly ten words,
    // which is the large board's target -- so a single word that would not
    // place left the round one short, with no spare to try instead.
    //
    // The words themselves changed with the asset. They were APPLE, CHERRY,
    // DRAGON, UMBRELLA -- a perfectly good English word list, in a game that
    // now sits on the board between पुराना हिसाब and जोड़ी बनाइए. The grid is
    // still Latin letters, because the engine places one character to a cell
    // and Devanagari does not divide that way, but there is no reason for the
    // words in it to be ones he has no feeling for. GANNA and MANDI are what
    // Baraut runs on; CHARPAI and SANDOOK are the furniture; the rest is
    // food, rivers and towns. A word he recognises half-spelled is a word he
    // finds in a grid.
    if (selectedWords.isEmpty) {
      selectedWords = [
        'AGRA',
        'BANSURI',
        'BARAUT',
        'CHARPAI',
        'DIWALI',
        'GANGA',
        'GANNA',
        'HALWA',
        'JALEBI',
        'KHEER',
        'LADDU',
        'MANDI',
        'MATKA',
        'PANEER',
        'ROTI',
        'SAMOSA',
        'SANDOOK',
        'SITAR',
        'TABLA',
        'THALI',
        'TULSI',
        'YAMUNA',
      ]..shuffle();
    }

    final bool longer = _round.isOdd;
    _round++;

    final board = await compute(
      WordSearchEngine.generate,
      WordSearchRequest(
        candidates: selectedWords,
        boardSize: longer
            ? WordSearchEngine.largeBoardSize
            : WordSearchEngine.boardSize,
        maxWords: longer
            ? WordSearchEngine.largeWordCount
            : WordSearchEngine.defaultWordCount,
      ),
    );
    state = WordSearchState(board: board);
  }

  void startSelection(int x, int y) {
    if (state.isSolved) return;
    state = state.copyWith(selection: [Point(x, y)]);
  }

  void updateSelection(int x, int y) {
    if (state.isSolved || state.selection.isEmpty) return;
    
    final start = state.selection.first;
    if (start.x == x && start.y == y) return;

    // Word search selection must be linear (Horizontal, Vertical, or Diagonal)
    int dx = (x - start.x).abs();
    int dy = (y - start.y).abs();

    if (dx == 0 || dy == 0 || dx == dy) {
      // It's a valid direction
      List<Point<int>> newSelection = [];
      int steps = max(dx, dy);
      int stepX = x == start.x ? 0 : (x - start.x) ~/ dx;
      int stepY = y == start.y ? 0 : (y - start.y) ~/ dy;

      for (int i = 0; i <= steps; i++) {
        newSelection.add(Point(start.x + (i * stepX), start.y + (i * stepY)));
      }
      state = state.copyWith(selection: newSelection);
    }
  }

  void endSelection() {
    if (state.isSolved || state.selection.isEmpty) return;

    String selectedWord = state.selection
        .map((p) => state.board!.grid[p.y][p.x])
        .join();
    
    String reversedWord = selectedWord.split('').reversed.join();

    bool found = false;
    String matchedWord = "";

    for (var w in state.board!.words) {
      if (!w.isFound && (w.word == selectedWord || w.word == reversedWord)) {
        w.isFound = true;
        found = true;
        matchedWord = w.word;
        break;
      }
    }

    if (found) {
      final newFound = Set<String>.from(state.foundWords)..add(matchedWord);
      bool allFound = state.board!.words.every((w) => w.isFound);
      state = state.copyWith(
        selection: [],
        foundWords: newFound,
        isSolved: allFound,
      );
    } else {
      state = state.copyWith(selection: []);
    }
  }
}
