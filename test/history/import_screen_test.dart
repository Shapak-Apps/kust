import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kust/core/net/game_import.dart';
import 'package:kust/core/storage/game_history_store.dart';
import 'package:kust/features/history/import_screen.dart';
import 'package:kust/l10n/app_locale.dart';
import 'package:kust/theme.dart';

class _FakeImporter extends GameImporter {
  final List<(ImportSite, String)> asked = [];

  @override
  Future<List<GameRecord>> fetch(ImportSite site, String username) async {
    asked.add((site, username));
    if (username == 'nobody') throw const ImportNotFound();
    return const [
      GameRecord(
        id: 'lichess-x1',
        playedAt: 0,
        isLocal: false,
        result: GameRecord.loss,
        reason: 'checkmate',
        playerIsWhite: false,
        uciMoves: ['e2e4', 'e7e5'],
        sanMoves: ['e4', 'e5'],
        botName: 'Ann',
        botElo: 1500,
        timeControl: '5+3',
      ),
    ];
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(GameHistoryStore.instance.imported.clear);

  testWidgets('finds a player\'s games, opens one for Review or Analysis', (
    tester,
  ) async {
    final importer = _FakeImporter();
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        supportedLocales: kSupportedLocales,
        localizationsDelegates: kLocalizationDelegates,
        home: ImportScreen(importer: importer),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('chess.com or lichess'), findsOneWidget);

    await tester.tap(find.text('lichess'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'nobody');
    await tester.tap(find.text('Find games'));
    await tester.pumpAndSettle();
    expect(find.text('No player called nobody'), findsOneWidget);

    await tester.enterText(find.byType(EditableText), 'merdan');
    await tester.tap(find.text('Find games'));
    await tester.pumpAndSettle();
    expect(importer.asked.last, (ImportSite.lichess, 'merdan'));
    expect(find.text('vs Ann (1500)'), findsOneWidget);
    expect(find.text('Loss'), findsOneWidget);

    await tester.tap(find.text('vs Ann (1500)'));
    await tester.pumpAndSettle();
    expect(find.text('Review'), findsOneWidget);
    expect(find.text('Analysis'), findsOneWidget);
    // Kept for those screens, which find it by id.
    expect(GameHistoryStore.instance.byId('lichess-x1')?.botName, 'Ann');
  });
}
