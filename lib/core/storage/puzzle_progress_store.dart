import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'package:kust/core/storage/app_storage.dart';
import 'package:kust/features/puzzles/puzzle_data.dart';

class PuzzleProgress {
  const PuzzleProgress({
    this.solved = const {},
    this.attempted = const {},
    this.revealed = const {},
    this.rating = 1000,
    this.highest = 1000,
  });

  final Set<String> solved;
  final Set<String> attempted;

  /// Puzzles whose solution was shown. Tracked apart from [solved]; a puzzle
  /// can be in both if it was later solved after a retry.
  final Set<String> revealed;
  final int rating;
  final int highest;

  int get attempts => attempted.length;

  bool isSolved(String puzzleId) => solved.contains(puzzleId);

  /// Revealed and never solved by the user.
  bool isRevealed(String puzzleId) =>
      revealed.contains(puzzleId) && !solved.contains(puzzleId);

  /// Solved or revealed, i.e. the user has moved past it.
  bool isCompleted(String puzzleId) =>
      solved.contains(puzzleId) || revealed.contains(puzzleId);
}

/// The part of the progress store the puzzle screen writes to, so tests can
/// swap in a fake that touches no disk.
abstract class PuzzleProgressRecorder {
  PuzzleProgress load();
  Future<void> recordMistake(PuzzleEntry puzzle);
  Future<void> recordSolved(PuzzleEntry puzzle, {required bool clean});
  Future<void> recordRevealed(PuzzleEntry puzzle);
}

class PuzzleProgressStore implements PuzzleProgressRecorder {
  PuzzleProgressStore._() : _boxOverride = null, _userIdOverride = null;

  /// Builds a store over an arbitrary box, for tests.
  @visibleForTesting
  PuzzleProgressStore.withBox(Box<dynamic> box, {String userId = 'test'})
    : _boxOverride = box,
      _userIdOverride = userId;

  static final PuzzleProgressStore instance = PuzzleProgressStore._();

  final Box<dynamic>? _boxOverride;
  final String? _userIdOverride;

  static const int _startRating = 1000;
  static const double _kFactor = 32;

  Box<dynamic> get _box => _boxOverride ?? Hive.box(AppStorage.puzzleBoxName);

  String get _key =>
      'progress_${_userIdOverride ?? AppStorage.instance.guestId}';

  ValueListenable<Box<dynamic>> listenable() => _box.listenable(keys: [_key]);

  @override
  PuzzleProgress load() {
    final raw = _box.get(_key);
    if (raw is! Map) {
      return const PuzzleProgress(rating: _startRating, highest: _startRating);
    }
    return PuzzleProgress(
      solved: _ids(raw['solved']),
      attempted: _ids(raw['attempted']),
      revealed: _ids(raw['revealed']),
      rating: raw['rating'] is int ? raw['rating'] as int : _startRating,
      highest: raw['highest'] is int ? raw['highest'] as int : _startRating,
    );
  }

  @override
  Future<void> recordMistake(PuzzleEntry puzzle) {
    return _record(puzzle, won: false);
  }

  @override
  Future<void> recordSolved(PuzzleEntry puzzle, {required bool clean}) {
    return _record(puzzle, won: clean, solved: true);
  }

  /// The solution was shown. Counts as a failed first attempt and is stored
  /// separately from solved puzzles.
  @override
  Future<void> recordRevealed(PuzzleEntry puzzle) {
    return _record(puzzle, won: false, revealed: true);
  }

  Future<void> _record(
    PuzzleEntry puzzle, {
    required bool won,
    bool solved = false,
    bool revealed = false,
  }) async {
    final current = load();
    var rating = current.rating;
    var highest = current.highest;
    final attempted = {...current.attempted};

    if (!attempted.contains(puzzle.id)) {
      rating = _nextRating(rating, puzzle.rating, won);
      highest = math.max(highest, rating);
      attempted.add(puzzle.id);
    }

    final nowSolved = solved ? {...current.solved, puzzle.id} : current.solved;

    final nowRevealed = revealed
        ? {...current.revealed, puzzle.id}
        : current.revealed;

    // Puzzles solved today, for the daily goal: each one counts once.
    final day = _dayOf(DateTime.now());
    var today = solvedOn(DateTime.now());
    if (solved && !current.solved.contains(puzzle.id)) today++;

    await _box.put(_key, {
      'day': day,
      'today': today,
      'solved': nowSolved.toList(),
      'revealed': nowRevealed.toList(),
      'attempted': attempted.toList(),
      'rating': rating,
      'highest': highest,
    });
  }

  static String _dayOf(DateTime d) => '${d.year}-${d.month}-${d.day}';

  /// How many puzzles were solved for the first time on [now]'s day.
  int solvedOn(DateTime now) {
    final raw = _box.get(_key);
    if (raw is! Map || raw['day'] != _dayOf(now)) return 0;
    final n = raw['today'];
    return n is int ? n : 0;
  }

  /// The progress as stored, to send to the account; null before any.
  Map<String, dynamic>? toMap() {
    final raw = _box.get(_key);
    return raw is Map ? Map<String, dynamic>.from(raw) : null;
  }

  /// What was last sent of the progress: the sets only grow, so their sizes
  /// and the ratings change whenever it does.
  String signature() {
    final p = load();
    return '${p.solved.length}:${p.attempted.length}:${p.revealed.length}:'
        '${p.rating}:${p.highest}';
  }

  /// Signing in: the account's progress joins this phone's. Puzzles done on
  /// either count; the account's rating wins.
  Future<void> merge(Map<String, dynamic> account) async {
    final here = load();
    final raw = _box.get(_key);
    final rating = account['rating'];
    final highest = account['highest'];
    await _box.put(_key, {
      'solved': {...here.solved, ..._ids(account['solved'])}.toList(),
      'revealed': {...here.revealed, ..._ids(account['revealed'])}.toList(),
      'attempted': {...here.attempted, ..._ids(account['attempted'])}.toList(),
      'rating': rating is int ? rating : here.rating,
      'highest': math.max(here.highest, highest is int ? highest : 0),
      if (raw is Map) 'day': raw['day'],
      if (raw is Map) 'today': raw['today'],
    });
  }

  /// Signing out: the next account (or guest) starts afresh.
  Future<void> clear() => _box.delete(_key);

  int _nextRating(int rating, int puzzleRating, bool won) {
    final expected = 1 / (1 + math.pow(10, (puzzleRating - rating) / 400));
    final score = won ? 1.0 : 0.0;
    final next = rating + (_kFactor * (score - expected)).round();
    return math.max(0, next);
  }

  Set<String> _ids(Object? value) {
    if (value is! List) return <String>{};
    return value.whereType<String>().toSet();
  }
}
