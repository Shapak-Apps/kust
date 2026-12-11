import 'dart:convert';

import 'package:dartchess/dartchess.dart';
import 'package:dio/dio.dart';

import 'package:kust/core/storage/game_history_store.dart';

/// Where games are imported from.
enum ImportSite { chessCom, lichess }

/// The player's name is not known to the site.
class ImportNotFound implements Exception {
  const ImportNotFound();
}

/// A player's recent games on chess.com or lichess, as game records seen
/// from that player's side, newest first, for Review and Analysis. Only
/// standard chess from the usual start. Both sites' public APIs need no
/// account.
class GameImporter {
  GameImporter({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 40),
              // lichess turns away requests without an app's name.
              headers: {'User-Agent': 'KustChess/6.7.1'},
            ),
          );

  final Dio _dio;

  static const int maxGames = 30;

  Future<List<GameRecord>> fetch(ImportSite site, String username) async {
    final name = username.trim();
    if (name.isEmpty) return const [];
    try {
      return switch (site) {
        ImportSite.lichess => await _lichess(name),
        ImportSite.chessCom => await _chessCom(name),
      };
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) throw const ImportNotFound();
      rethrow;
    }
  }

  Future<List<GameRecord>> _lichess(String name) async {
    final res = await _dio.get<String>(
      'https://lichess.org/api/games/user/${Uri.encodeComponent(name)}',
      queryParameters: {'max': maxGames, 'moves': true, 'opening': true},
      options: Options(
        headers: {'Accept': 'application/x-ndjson'},
        responseType: ResponseType.plain,
      ),
    );
    return [
      for (final line in const LineSplitter().convert(res.data ?? ''))
        if (line.trim().isNotEmpty)
          ?lichessGame(jsonDecode(line) as Map<String, dynamic>, name),
    ];
  }

  Future<List<GameRecord>> _chessCom(String name) async {
    final user = Uri.encodeComponent(name.toLowerCase());
    final archives = await _dio.get<Map<String, dynamic>>(
      'https://api.chess.com/pub/player/$user/games/archives',
    );
    final months = [
      for (final a in (archives.data?['archives'] as List? ?? const []))
        a as String,
    ];
    final games = <GameRecord>[];
    // The newest month first, and the one before while there are few.
    for (final month in months.reversed.take(2)) {
      final res = await _dio.get<Map<String, dynamic>>(month);
      final list = (res.data?['games'] as List? ?? const []).reversed;
      for (final g in list) {
        final record = chessComGame(g as Map<String, dynamic>, name);
        if (record != null) games.add(record);
      }
      if (games.length >= maxGames) break;
    }
    return games.take(maxGames).toList();
  }
}

/// The moves of [sans] from the start, in our UCI and SAN; null when one
/// is not legal.
({List<String> uci, List<String> san})? _line(Iterable<String> sans) {
  Position p = Chess.initial;
  final uci = <String>[];
  final san = <String>[];
  for (final text in sans) {
    final move = p.parseSan(text);
    if (move is! NormalMove) return null;
    final (next, written) = p.makeSan(move);
    uci.add(move.uci);
    san.add(written);
    p = next;
  }
  return uci.isEmpty ? null : (uci: uci, san: san);
}

String _same(String name) => name.toLowerCase();

/// One game from lichess' NDJSON export, seen from [username]'s side.
GameRecord? lichessGame(Map<String, dynamic> json, String username) {
  if (json['variant'] != 'standard' || json['initialFen'] != null) return null;
  final players = json['players'] as Map<String, dynamic>?;
  final white = players?['white'] as Map<String, dynamic>?;
  final black = players?['black'] as Map<String, dynamic>?;
  String? nameOf(Map<String, dynamic>? p) =>
      (p?['user'] as Map<String, dynamic>?)?['name'] as String? ??
      (p?['aiLevel'] != null ? 'Stockfish ${p!['aiLevel']}' : null);
  final whiteName = nameOf(white);
  final blackName = nameOf(black);
  final meWhite = whiteName != null && _same(whiteName) == _same(username);
  if (!meWhite && (blackName == null || _same(blackName) != _same(username))) {
    return null;
  }
  final line = _line(
    (json['moves'] as String? ?? '').split(' ').where((m) => m.isNotEmpty),
  );
  if (line == null) return null;
  final winner = json['winner'] as String?;
  final status = json['status'] as String? ?? '';
  final clock = json['clock'] as Map<String, dynamic>?;
  final them = meWhite ? black : white;
  return GameRecord(
    id: 'lichess-${json['id']}',
    playedAt: (json['createdAt'] as num? ?? 0).toInt(),
    isLocal: false,
    result: winner == null
        ? GameRecord.draw
        : (winner == 'white') == meWhite
        ? GameRecord.win
        : GameRecord.loss,
    reason: switch (status) {
      'mate' => 'checkmate',
      'resign' => 'resign',
      'outoftime' || 'timeout' => 'timeout',
      'stalemate' => 'stalemate',
      'draw' => 'agreement',
      _ => status,
    },
    playerIsWhite: meWhite,
    uciMoves: line.uci,
    sanMoves: line.san,
    botId: 'lichess',
    botName: nameOf(them) ?? '?',
    botElo: (them?['rating'] as num?)?.toInt(),
    timeControl: clock == null
        ? null
        : '${(clock['initial'] as num) ~/ 60}+${clock['increment']}',
  );
}

/// One game from a chess.com monthly archive, seen from [username]'s side.
GameRecord? chessComGame(Map<String, dynamic> json, String username) {
  if (json['rules'] != 'chess') return null;
  final setup = json['initial_setup'] as String?;
  if (setup != null && setup.isNotEmpty && setup != kInitialFEN) return null;
  final white = json['white'] as Map<String, dynamic>?;
  final black = json['black'] as Map<String, dynamic>?;
  final meWhite = _same(white?['username'] as String? ?? '') == _same(username);
  if (!meWhite &&
      _same(black?['username'] as String? ?? '') != _same(username)) {
    return null;
  }
  final line = _line(
    PgnGame.parsePgn(json['pgn'] as String? ?? '').moves
        .mainline()
        .map((d) => d.san),
  );
  if (line == null) return null;
  final mine = (meWhite ? white : black)?['result'] as String? ?? '';
  final theirs = (meWhite ? black : white)?['result'] as String? ?? '';
  const draws = {
    'agreed',
    'repetition',
    'stalemate',
    'insufficient',
    '50move',
    'timevsinsufficient',
  };
  final them = meWhite ? black : white;
  final control = json['time_control'] as String? ?? '';
  final parts = control.split('+');
  final base = int.tryParse(parts.first);
  return GameRecord(
    id: 'chesscom-${json['uuid'] ?? Uri.parse(json['url'] as String? ?? '').pathSegments.lastOrNull}',
    playedAt: ((json['end_time'] as num? ?? 0) * 1000).toInt(),
    isLocal: false,
    result: mine == 'win'
        ? GameRecord.win
        : draws.contains(mine)
        ? GameRecord.draw
        : GameRecord.loss,
    reason: switch (mine == 'win' ? theirs : mine) {
      'checkmated' => 'checkmate',
      'resigned' => 'resign',
      'timeout' => 'timeout',
      'abandoned' => 'abandoned',
      'agreed' => 'agreement',
      final other => other,
    },
    playerIsWhite: meWhite,
    uciMoves: line.uci,
    sanMoves: line.san,
    botId: 'chesscom',
    botName: them?['username'] as String? ?? '?',
    botElo: (them?['rating'] as num?)?.toInt(),
    // Daily games ("1/86400") have no clock to show.
    timeControl: base == null || control.contains('/')
        ? null
        : '${base ~/ 60}+${parts.length > 1 ? parts[1] : 0}',
  );
}
