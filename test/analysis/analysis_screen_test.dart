import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kust/core/storage/game_history_store.dart';
import 'package:kust/features/analysis/analysis_screen.dart';
import 'package:kust/features/game/chess/chess_engine.dart';
import 'package:kust/features/puzzles/puzzle_board.dart';
import 'package:kust/l10n/app_locale.dart';
import 'package:kust/theme.dart';

const _game = GameRecord(
  id: 'g',
  playedAt: 0,
  isLocal: false,
  result: GameRecord.win,
  reason: '',
  playerIsWhite: true,
  uciMoves: ['e2e4', 'e7e5', 'g1f3'],
  sanMoves: ['e4', 'e5', 'Nf3'],
  botName: 'Karl',
  botElo: 1000,
);

/// Two lines from any position: the first legal-looking pair for the
/// positions the test visits.
Future<List<EngineLine>> _engine(String fen, int lines) async => [
  if (fen.contains(' w '))
    const EngineLine(
      score: EvalScore(cp: 40),
      moves: ['f1c4', 'b8c6'],
      depth: 20,
    )
  else
    const EngineLine(
      score: EvalScore(cp: -15),
      moves: ['b8c6', 'f1b5'],
      depth: 20,
    ),
];

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a game opens at its move with the engine line; a tap on the '
      'line plays it as a variation', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        supportedLocales: kSupportedLocales,
        localizationsDelegates: kLocalizationDelegates,
        home: const AnalysisScreen(
          gameId: 'g',
          record: _game,
          initialPly: 2,
          engine: _engine,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // After 1. e4 e5, White to move: the line reads with move numbers.
    expect(find.text('2. Nf3 Nc6'), findsNothing);
    expect(find.text('2. Bc4 Nc6'), findsOneWidget);
    expect(find.text('+0.40'), findsWidgets);
    expect(find.text('Depth 20'), findsOneWidget);

    await tester.tap(find.text('2. Bc4 Nc6'));
    await tester.pumpAndSettle();
    final board = tester.widget<PuzzleBoard>(find.byType(PuzzleBoard));
    expect(board.position.fen, startsWith('rnbqkbnr/pppp1ppp/8/4p3/2B1P3'));
    // The game's Nf3 stays the main line; Bc4 is the side line.
    expect(find.text('Nf3'), findsOneWidget);
    expect(find.text('Bc4'), findsOneWidget);

    // Back to e5, then forward follows the main line again.
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pumpAndSettle();
    expect(
      tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).position.fen,
      contains('5N2'),
    );
  });
}
