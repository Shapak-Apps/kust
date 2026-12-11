import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:kust/core/net/game_import.dart';
import 'package:kust/core/storage/game_history_store.dart';

Map<String, dynamic> _chessCom({
  String rules = 'chess',
  String? setup,
  String whiteResult = 'win',
  String blackResult = 'checkmated',
}) => {
  'url': 'https://www.chess.com/game/live/123',
  'uuid': 'abc',
  'pgn':
      '[Event "Live Chess"]\n[White "Ann"]\n[Black "merdan"]\n\n'
      '1. e4 {[%clk 0:04:57.6]} 1... e5 {[%clk 0:04:58]} 2. Bc4 Nc6 '
      '3. Qh5 Nf6 4. Qxf7# 1-0',
  'time_control': '180+2',
  'end_time': 1796753514,
  'rules': rules,
  'initial_setup': ?setup,
  'white': {'username': 'Ann', 'rating': 1500, 'result': whiteResult},
  'black': {'username': 'Merdan', 'rating': 1400, 'result': blackResult},
};

void main() {
  test('a lichess game, from the asked player\'s side', () {
    final json = jsonDecode(
      File('test/core/net/fixtures/lichess_game.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final g = lichessGame(json, 'Thibault')!;
    expect(g.id, 'lichess-0Kj6tGzU');
    expect(g.playerIsWhite, isFalse);
    expect(g.result, GameRecord.win);
    expect(g.reason, 'checkmate');
    expect(g.botName, 'chrizzz82');
    expect(g.botElo, 1802);
    expect(g.timeControl, '5+3');
    expect(g.sanMoves.first, 'd4');
    expect(g.sanMoves.last, 'Rxf1#');
    expect(g.uciMoves.first, 'd2d4');
    // Castling is stored as the king taking its rook, as our games are.
    expect(g.uciMoves[g.sanMoves.indexOf('O-O')], 'e1h1');
    expect(lichessGame(json, 'someone-else'), isNull);
    expect(lichessGame({...json, 'variant': 'chess960'}, 'thibault'), isNull);
  });

  test('a chess.com game, its clock comments ignored', () {
    final g = chessComGame(_chessCom(), 'merdan')!;
    expect(g.id, 'chesscom-abc');
    expect(g.playerIsWhite, isFalse);
    expect(g.result, GameRecord.loss);
    expect(g.reason, 'checkmate');
    expect(g.sanMoves, ['e4', 'e5', 'Bc4', 'Nc6', 'Qh5', 'Nf6', 'Qxf7#']);
    expect(g.botName, 'Ann');
    expect(g.timeControl, '3+2');
    expect(g.playedAt, 1796753514000);
  });

  test('chess.com draws, variants and other starts', () {
    final draw = chessComGame(
      _chessCom(whiteResult: 'repetition', blackResult: 'repetition'),
      'Ann',
    )!;
    expect(draw.result, GameRecord.draw);
    expect(draw.reason, 'repetition');
    expect(chessComGame(_chessCom(rules: 'chess960'), 'Ann'), isNull);
    expect(
      chessComGame(_chessCom(setup: '8/8/8/8/8/8/8/K6k w - - 0 1'), 'Ann'),
      isNull,
    );
  });

  test('imported games are found by id but never saved', () async {
    final store = GameHistoryStore.instance;
    final g = chessComGame(_chessCom(), 'merdan')!;
    store.imported[g.id] = g;
    expect(store.byId(g.id), same(g));
    // Would write to the phone's history box if it were not guarded.
    await store.setAccuracy(g.id, 80);
    store.imported.remove(g.id);
  });
}
