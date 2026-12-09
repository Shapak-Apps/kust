import 'package:dartchess/dartchess.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kust/features/analysis/analysis_tree.dart';
import 'package:kust/features/game/chess/chess_engine.dart';

NormalMove _m(String uci) => Move.parse(uci)! as NormalMove;

void main() {
  test('a game opens as the main line, at the start', () {
    final tree = AnalysisTree.fromMoves(['e2e4', 'e7e5', 'g1f3']);
    expect(tree.current, tree.root);
    tree.toEnd();
    expect(tree.current.san, 'Nf3');
    expect(tree.current.ply, 3);
    expect(tree.current.isMainline, isTrue);
  });

  test('a new move branches off; the same move follows the line', () {
    final tree = AnalysisTree.fromMoves(['e2e4', 'e7e5']);
    tree.forward();
    final c5 = tree.play(_m('c7c5'))!;
    expect(c5.isMainline, isFalse);
    expect(tree.root.children.first.children.length, 2);
    tree.back();
    expect(tree.play(_m('e7e5'))!.isMainline, isTrue);
    expect(tree.root.children.first.children.length, 2);
    expect(tree.play(_m('e1e3')), isNull, reason: 'illegal');
  });

  test('castling from the engine (king two squares) is the same move', () {
    final tree = AnalysisTree.fromMoves([
      'e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4', 'g8f6', //
    ])..toEnd();
    expect(tree.play(_m('e1g1'))!.san, 'O-O');
  });

  test('promote and delete a variation', () {
    final tree = AnalysisTree.fromMoves(['e2e4', 'e7e5']);
    tree.forward();
    final c5 = tree.play(_m('c7c5'))!;
    tree.promote(c5);
    expect(c5.isMainline, isTrue);
    tree.delete(c5);
    expect(tree.current.san, 'e4');
    expect(tree.root.children.first.children.single.san, 'e5');
  });

  test('PGN keeps the variations, both ways', () {
    final tree = AnalysisTree.fromMoves(['e2e4', 'e7e5', 'g1f3']);
    tree.forward();
    tree.play(_m('c7c5'));
    final pgn = tree.toPgn();
    expect(pgn, contains('1. e4 e5 ( 1... c5 ) 2. Nf3'));
    final back = AnalysisTree.fromPgn(pgn)!;
    expect(back.toPgn(), pgn);
  });

  test('a FEN start goes into the PGN and comes back', () {
    final start = Chess.fromSetup(
      Setup.parseFen('4k3/8/8/8/8/8/4P3/4K3 w - - 0 1'),
    );
    final tree = AnalysisTree(start)..play(_m('e2e4'));
    final back = AnalysisTree.fromPgn(tree.toPgn())!;
    expect(back.root.position.fen, start.fen);
    expect(back.root.children.single.san, 'e4');
    expect(AnalysisTree.fromPgn('hello'), isNull);
  });

  test('engine info lines read as White-side scores with the whole line', () {
    const info =
        'info depth 18 seldepth 24 multipv 1 score cp -35 nodes 1 nps 1 pv e7e5 g1f3 b8c6';
    final black = EngineLine.parse(info, whiteToMove: false)!;
    expect(black.score.cp, 35);
    expect(black.depth, 18);
    expect(black.moves, ['e7e5', 'g1f3', 'b8c6']);
    final mate = EngineLine.parse(
      'info depth 9 score mate 2 pv d1h5',
      whiteToMove: true,
    )!;
    expect(mate.score.mate, 2);
    expect(EngineLine.parse('info depth 3', whiteToMove: true), isNull);
  });
}
