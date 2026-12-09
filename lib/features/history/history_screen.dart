import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:kust/core/net/account.dart';
import 'package:kust/core/net/players_repository.dart';
import 'package:kust/core/storage/game_history_store.dart';
import 'package:kust/ui/player_avatar.dart';
import 'package:kust/features/history/history_analysis.dart';
import 'package:kust/ui/kust_button.dart';
import 'package:kust/ui/kust_controls.dart';
import 'package:kust/ui/kust_sheet.dart';
import 'package:kust/ui/pressable.dart';
import 'package:kust/ui/felt_header.dart';
import 'package:kust/ui/kust_list_row.dart';
import 'package:kust/ui/tokens.dart';
import 'package:kust/l10n/app_locale.dart';

/// The result of a game as a short phrase, in the language in use (or in
/// [t] when given).
String describeResult(GameRecord game, [AppL10n? t]) {
  t ??= AppText.now;
  if (game.isLocal) {
    return switch (game.result) {
      GameRecord.whiteWon => t.resultWhiteWon,
      GameRecord.blackWon => t.resultBlackWon,
      _ => t.resultDraw,
    };
  }
  return switch (game.result) {
    GameRecord.win => t.resultWin,
    GameRecord.loss => t.resultLoss,
    _ => t.resultDraw,
  };
}

Color resultColor(BuildContext context, GameRecord game) {
  final k = context.k;
  if (game.isLocal || game.result == GameRecord.draw) return k.muted;
  return game.result == GameRecord.win ? k.success : k.danger;
}

String formatGameDate(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  final t = AppText.now;
  if (diff == 0) return t.today;
  if (diff == 1) return t.yesterday;
  final months = t.monthsShort.split(',');
  return t.dateShort(months[date.month - 1], date.day);
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    return Scaffold(
      backgroundColor: k.bg,
      body: Column(
        children: [
          FeltHeader(
            title: context.t.gameHistory,
            onBack: () =>
                context.canPop() ? context.pop() : context.go('/play'),
            action: (
              Icons.download_rounded,
              context.t.importGames,
              () => context.push('/import'),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: GameHistoryStore.instance.listenable(),
              builder: (context, _, _) {
                final games = GameHistoryStore.instance.all();
                if (games.isEmpty) return const _EmptyHistory();
                // No side padding on the list, so the hairlines run edge to
                // edge; each row pads its own content.
                return ListView.separated(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    8,
                    0,
                    MediaQuery.paddingOf(context).bottom + 24,
                  ),
                  itemCount: games.length,
                  separatorBuilder: (context, _) =>
                      Divider(height: 1, thickness: 1, color: context.k.line),
                  itemBuilder: (context, i) => GameTile(game: games[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded, size: 40, color: k.muted),
            const SizedBox(height: 12),
            Text(context.t.histNoGames, style: k.title),
            const SizedBox(height: 4),
            Text(
              context.t.histNoGamesSub,
              textAlign: TextAlign.center,
              style: k.body.copyWith(color: k.muted),
            ),
            const SizedBox(height: 20),
            KustButton(
              label: context.t.playAGame,
              expand: false,
              onTap: () => context.go('/play'),
            ),
          ],
        ),
      ),
    );
  }
}

/// One finished game as a row: opponent, result, date and accuracy. Opens
/// the replay; a long press offers to delete it.
class GameTile extends StatelessWidget {
  const GameTile({
    super.key,
    required this.game,
    this.readOnly = false,
    this.owner,
  });

  /// Whose game it is, when it is someone else's.
  final String? owner;

  final GameRecord game;

  /// Someone else's game: it opens for watching and can't be deleted.
  final bool readOnly;

  /// A long press: open the game on the analysis board, or delete it.
  void _actions(BuildContext context) {
    HapticFeedback.selectionClick();
    showKustSheet<void>(
      context,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KustSheetHeader(
            title: game.isLocal
                ? sheetContext.t.passAndPlay
                : game.botName ?? 'Bot',
            subtitle: describeResult(game, sheetContext.t),
          ),
          KustListRow(
            divider: false,
            leading: const KustIconTile(Icons.query_stats_rounded, size: 36),
            title: Text(
              sheetContext.t.analysisOpen,
              style: sheetContext.k.rowTitle,
            ),
            onTap: () {
              Navigator.of(sheetContext).pop();
              context.push(
                '/analysis?game=${Uri.encodeQueryComponent(game.id)}',
                extra: game,
              );
            },
          ),
          if (!readOnly)
            KustListRow(
              divider: false,
              leading: const KustIconTile(
                Icons.delete_outline_rounded,
                size: 36,
              ),
              title: Text(
                sheetContext.t.delete,
                style: sheetContext.k.rowTitle,
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _confirmDelete(context);
              },
            ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showKustSheet<void>(
      context,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KustSheetHeader(
            title: sheetContext.t.deleteGameTitle,
            subtitle: sheetContext.t.deleteGameSub,
          ),
          KustButton(
            label: sheetContext.t.delete,
            onTap: () {
              Navigator.of(sheetContext).pop();
              GameHistoryStore.instance.delete(game.id);
            },
          ),
          const SizedBox(height: 8),
          KustButton(
            label: sheetContext.t.keep,
            style: KustButtonStyle.outline,
            onTap: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final accuracy = game.analyzed ? game.accuracy : null;
    final change = game.ratingChange;

    // A flat row: no card around it. Rows are separated by hairlines.
    return Semantics(
      button: true,
      label:
          '${game.isLocal ? context.t.semGamePassPlay : context.t.semGameVsBot(game.botName ?? '')}, '
          '${describeResult(game, context.t)}'
          '${accuracy == null ? '' : ', ${context.t.semAccuracy(accuracy.toStringAsFixed(1))}'}',
      excludeSemantics: true,
      child: KustListRow(
        // The lists around it put their hairlines between rows.
        divider: false,
        onTap: () => context.push(
          owner == null
              ? '/history/${game.id}'
              : '/history/${game.id}?owner=${Uri.encodeQueryComponent(owner!)}',
          extra: readOnly ? game : null,
        ),
        onLongPress: () => _actions(context),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 20,
              child: Icon(
                _kindIcon(game),
                size: 20,
                color: game.isLocal || game.practice ? k.muted : k.accent,
              ),
            ),
            const SizedBox(width: 12),
            _Avatar(game: game),
          ],
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(
                game.isLocal ? context.t.passAndPlay : game.botName ?? 'Bot',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: k.rowTitle,
              ),
            ),
            if (game.botElo != null) ...[
              const SizedBox(width: 6),
              Text('(${game.botElo})', style: k.caption.copyWith(fontSize: 14)),
            ],
            const SizedBox(width: 8),
            _ResultBadge(game: game),
          ],
        ),
        meta: Text(
          '${formatGameDate(game.date)}'
          '${game.practice ? ' · ${context.t.practiceTag}' : ''}'
          '${change == null ? '' : ' · ${change > 0 ? '+' : ''}$change'}',
          style: k.caption,
        ),
        trailing: _AnalysisSlot(game: game),
      ),
    );
  }

  static IconData _kindIcon(GameRecord game) {
    if (game.isLocal) return Icons.people_outline_rounded;
    if (game.practice) return Icons.school_outlined;
    return game.timeControl == null
        ? Icons.hourglass_empty_rounded
        : Icons.bolt_rounded;
  }
}

/// Right end of a history row: the game's accuracy, or an Analyze button that
/// turns into a live percentage while it runs and then into the accuracy.
class _AnalysisSlot extends StatelessWidget {
  const _AnalysisSlot({required this.game});

  final GameRecord game;

  Future<void> _start(BuildContext context) async {
    final ok = await HistoryAnalysis.instance.start(game);
    if (ok || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.t.analysisUnavailable)));
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    // Shown only once Analyze has been tapped, even if already worked out.
    final accuracy = game.analyzed ? game.accuracy : null;

    Widget slot(Widget child) => SizedBox(
      width: 76,
      child: Align(alignment: Alignment.centerRight, child: child),
    );

    if (accuracy != null) {
      return slot(Text('${accuracy.toStringAsFixed(1)}%', style: k.number));
    }
    if (!HistoryAnalysis.canAnalyze(game)) return const SizedBox.shrink();

    return ValueListenableBuilder<AnalysisState?>(
      valueListenable: HistoryAnalysis.instance.stateFor(game.id),
      builder: (context, state, _) {
        if (state?.status == AnalysisStatus.running) {
          return slot(
            Text(
              '${state!.percent}%',
              style: k.body.copyWith(
                fontWeight: FontWeight.w800,
                color: k.accent,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          );
        }
        final failed = state?.status == AnalysisStatus.failed;
        return slot(
          // Just the icon, no circle around it; the hit area stays generous.
          Semantics(
            button: true,
            label: failed ? context.t.retryAnalysis : context.t.analyzeGame,
            excludeSemantics: true,
            child: Pressable(
              onTap: () => _start(context),
              scale: 0.9,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  failed ? Icons.refresh_rounded : Icons.insights_rounded,
                  size: 28,
                  color: k.ink,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Small square with + (win), - (loss) or = (draw) like the reference list.
class _ResultBadge extends StatelessWidget {
  const _ResultBadge({required this.game});

  final GameRecord game;

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final String symbol;
    final Color color;
    if (game.isLocal || game.result == GameRecord.draw) {
      symbol = '=';
      color = k.muted;
    } else if (game.result == GameRecord.win) {
      symbol = '+';
      color = k.success;
    } else {
      symbol = '\u2212';
      color = k.danger;
    }
    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        symbol,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          height: 1,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.game});

  final GameRecord game;

  @override
  Widget build(BuildContext context) {
    // A game with a friend: their own photo.
    if (game.botId == 'online' && game.botName != null) {
      final name = game.botName!;
      return FutureBuilder<String?>(
        future: PlayersRepository.instance.avatarKeyOf(name),
        builder: (_, snap) => PlayerAvatar(
          size: 36,
          name: name,
          photo: avatarImage(avatarUrlFor(snap.data)),
        ),
      );
    }
    final path = game.botId == null ? null : 'assets/bots/${_asset(game)}.webp';
    // Avatars here are square: no corner rounding.
    if (path == null) {
      return const KustIconTile(
        Icons.people_outline_rounded,
        radius: 0,
        size: 36,
      );
    }
    return Image.asset(
      path,
      width: 36,
      height: 36,
      cacheWidth: 108,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) =>
          const KustIconTile(Icons.smart_toy_outlined, radius: 0, size: 36),
    );
  }

  static String _asset(GameRecord game) {
    final name = game.botName ?? '';
    return name.isEmpty ? '' : name[0].toUpperCase() + name.substring(1);
  }
}
