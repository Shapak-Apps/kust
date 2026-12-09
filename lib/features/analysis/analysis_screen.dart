import 'dart:async';

import 'package:dartchess/dartchess.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kust/core/storage/game_history_store.dart';
import 'package:kust/features/analysis/analysis_tree.dart';
import 'package:kust/features/game/chess/analysis_cache.dart';
import 'package:kust/features/game/chess/board/move_arrow.dart';
import 'package:kust/features/game/chess/castling.dart';
import 'package:kust/features/game/chess/chess_engine.dart';
import 'package:kust/features/game/chess/game_analyzer.dart';
import 'package:kust/features/game/chess/move_feedback.dart';
import 'package:kust/features/game/chess/move_sounds.dart';
import 'package:kust/features/game/chess/openings.dart';
import 'package:kust/features/game/chess/sound_service.dart';
import 'package:kust/features/game/evaluation_bar.dart';
import 'package:kust/features/game/game_export.dart';
import 'package:kust/features/game/quality_badge.dart';
import 'package:kust/features/history/history_screen.dart';
import 'package:kust/features/history/pgn.dart';
import 'package:kust/features/puzzles/puzzle_board.dart';
import 'package:kust/l10n/app_locale.dart';
import 'package:kust/ui/kust_action_bar.dart';
import 'package:kust/ui/kust_controls.dart';
import 'package:kust/ui/kust_list_row.dart';
import 'package:kust/ui/kust_sheet.dart';
import 'package:kust/ui/kust_top_bar.dart';
import 'package:kust/ui/pressable.dart';
import 'package:kust/ui/tokens.dart';

/// The analysis board: any position, any move. The engine's best lines
/// and score follow the board, each move played is rated, tried moves
/// become variations, and the openings book shows the theory from here.
/// Opens empty, or on a game from the history at one of its moves.
class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({
    super.key,
    this.gameId,
    this.record,
    this.initialPly = 0,
    this.engine,
  });

  /// The game to analyse, from my history (or [record]).
  final String? gameId;

  /// Someone else's game, which is not in my history.
  final GameRecord? record;

  /// The move of the game to open on.
  final int initialPly;

  /// Overrides the engine's lines (for tests); null on phones uses
  /// Stockfish.
  final Future<List<EngineLine>> Function(String fen, int lines)? engine;

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

/// How deep each pass of the engine looks, and for how long at most: a
/// quick look first, then deeper while the position stays on the board.
const List<(int, int)> _passes = [(12, 700), (16, 1800), (20, 4500)];

class _AnalysisScreenState extends State<AnalysisScreen> {
  late final GameRecord? _game =
      widget.record ??
      (widget.gameId == null
          ? null
          : GameHistoryStore.instance.byId(widget.gameId!));

  late AnalysisTree _tree = _startTree();

  /// The PGN headers of the game being analysed (names, date, result).
  late Map<String, String> _headers = _game == null
      ? const {}
      : PgnGame.parsePgn(buildPgn(_game)).headers;

  late bool _flip = _game != null && !_game.isLocal && !_game.playerIsWhite;

  // Settings, kept between visits.
  bool _engineOn = true;
  int _lineCount = 2;
  bool _bestArrow = true;
  bool _threatArrow = false;
  bool _feedbackOn = true;

  /// The engine's deepest lines for each position seen.
  final Map<String, List<EngineLine>> _lines = {};

  /// The other side's best move, as if it were their turn.
  final Map<String, String?> _threats = {};

  /// The rating of each move played on the board.
  final Map<AnalysisNode, MoveQuality> _quality = {};

  /// Bumped whenever the board changes: older searches stop counting.
  int _gen = 0;
  bool _thinking = false;
  bool _engineFailed = false;

  final GlobalKey _currentMove = GlobalKey();

  bool get _canEngine => widget.engine != null || ChessEngine.isSupported;

  AnalysisTree _startTree() {
    final game = _game;
    if (game == null) return AnalysisTree();
    final tree = AnalysisTree.fromMoves(game.uciMoves);
    for (var i = 0; i < widget.initialPly && tree.forward() != null; i++) {}
    return tree;
  }

  static const _prefEngine = 'analysis_engine';
  static const _prefLines = 'analysis_lines';
  static const _prefBest = 'analysis_best_arrow';
  static const _prefThreat = 'analysis_threat_arrow';
  static const _prefFeedback = 'analysis_feedback';

  @override
  void initState() {
    super.initState();
    unawaited(openingBook().then((_) => mounted ? setState(() {}) : null));
    SharedPreferences.getInstance().then((prefs) {
      if (!mounted) return;
      setState(() {
        _engineOn = prefs.getBool(_prefEngine) ?? true;
        _lineCount = prefs.getInt(_prefLines) ?? 2;
        _bestArrow = prefs.getBool(_prefBest) ?? true;
        _threatArrow = prefs.getBool(_prefThreat) ?? false;
        _feedbackOn = prefs.getBool(_prefFeedback) ?? true;
      });
      _analyse();
    });
  }

  @override
  void dispose() {
    _gen++;
    ChessEngine.instance.stopLines();
    super.dispose();
  }

  Future<void> _save(String key, Object value) async {
    final prefs = await SharedPreferences.getInstance();
    switch (value) {
      case final bool b:
        await prefs.setBool(key, b);
      case final int i:
        await prefs.setInt(key, i);
    }
  }

  // ---- The board ----

  /// Shows the tree's current position, with the step's sound when it is
  /// one move on, and sets the engine to it.
  void _moved({AnalysisNode? from}) {
    final now = _tree.current;
    if (from != null && now.parent == from && now.move != null) {
      SoundService.instance.playSfx(
        moveSoundFor(from.position, now.move!, now.position),
      );
    } else if (from != null && from.parent == now) {
      SoundService.instance.playSfx('move.wav');
    }
    setState(() {});
    _analyse();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _currentMove.currentContext;
      if (c != null && c.mounted) {
        Scrollable.ensureVisible(
          c,
          alignment: 0.5,
          duration: const Duration(milliseconds: 180),
        );
      }
    });
  }

  void _play(NormalMove move) {
    final from = _tree.current;
    if (_tree.play(move) != null) _moved(from: from);
  }

  void _playUci(String uci) {
    final move = Move.parse(uci);
    if (move is NormalMove) _play(move);
  }

  void _goTo(AnalysisNode node) {
    final from = _tree.current;
    if (node == from) return;
    _tree.current = node;
    _moved(from: from);
  }

  void _back() {
    final from = _tree.current;
    if (_tree.back() != null) _moved(from: from);
  }

  void _forward() {
    final from = _tree.current;
    if (_tree.forward() != null) _moved(from: from);
  }

  // ---- The engine ----

  Future<void> _analyse() async {
    final gen = ++_gen;
    ChessEngine.instance.stopLines();
    final node = _tree.current;
    final position = node.position;
    bool stale() => gen != _gen || !mounted;
    if (!_engineOn || !_canEngine || position.isGameOver) {
      if (_thinking) setState(() => _thinking = false);
      return;
    }
    setState(() {
      _thinking = true;
      _engineFailed = false;
    });
    try {
      if (_feedbackOn && node.parent != null && !_quality.containsKey(node)) {
        await _rate(node, stale);
      }
      final fen = position.fen;
      for (final (depth, ms) in _passes) {
        if (stale()) return;
        if ((_lines[fen]?.firstOrNull?.depth ?? 0) >= depth) continue;
        final got = await _engineLines(fen, depth, Duration(milliseconds: ms));
        if (stale()) return;
        if (got.isNotEmpty) setState(() => _lines[fen] = got);
        if (_threatArrow && !_threats.containsKey(fen)) {
          await _findThreat(position, stale);
        }
      }
    } catch (_) {
      if (!stale()) setState(() => _engineFailed = true);
    } finally {
      if (!stale()) setState(() => _thinking = false);
    }
  }

  Future<List<EngineLine>> _engineLines(String fen, int depth, Duration time) {
    final fake = widget.engine;
    if (fake != null) return fake(fen, _lineCount);
    return ChessEngine.instance.engineLines(
      fen,
      lines: _lineCount,
      depth: depth,
      thinkTime: time,
    );
  }

  /// Rates the move that led to [node], as in a game.
  Future<void> _rate(AnalysisNode node, bool Function() stale) async {
    if (widget.engine != null) return;
    final before = node.parent!.position;
    final move = node.move!;
    final played = engineUci(move, before);
    final analysis = await sharedMoveAnalyzer(
      beforeFen: before.fen,
      playedUci: played,
      afterFen: node.position.fen,
      thinkTime: kAnalysisThinkTime,
      isStale: stale,
    );
    if (analysis == null || stale()) return;
    final book = loadedOpeningBook;
    final quality =
        book != null && isBookMove(book, _tree.positionsTo(node), node.ply)
        ? MoveQuality.book
        : classifyPlayedMove(
            before: before,
            after: node.position,
            move: move,
            bestCp: analysis.bestCp,
            playedCp: analysis.playedCp,
            secondBestCp: analysis.secondBestCp,
            isBest: analysis.bestUci == played,
          );
    setState(() => _quality[node] = quality);
  }

  /// The other side's best move if it were their turn: what they threaten.
  Future<void> _findThreat(Position position, bool Function() stale) async {
    if (widget.engine != null || position.isCheck) {
      _threats[position.fen] = null;
      return;
    }
    final parts = position.fen.split(' ');
    parts[1] = parts[1] == 'w' ? 'b' : 'w';
    parts[3] = '-';
    final fen = parts.join(' ');
    try {
      Chess.fromSetup(Setup.parseFen(fen));
    } on Exception {
      _threats[position.fen] = null; // their king would be in check
      return;
    }
    final best = await ChessEngine.instance.candidateMoves(
      fen,
      lines: 1,
      depth: 12,
      thinkTime: const Duration(milliseconds: 600),
    );
    if (stale()) return;
    setState(() => _threats[position.fen] = best.firstOrNull?.uci);
  }

  void _setEngine(bool on) {
    setState(() => _engineOn = on);
    _save(_prefEngine, on);
    if (!on) ChessEngine.instance.stopLines();
    _analyse();
  }

  // ---- Sheets ----

  void _snack(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );

  void _replace(AnalysisTree tree, {Map<String, String> headers = const {}}) {
    setState(() {
      _tree = tree;
      _headers = headers;
      _quality.clear();
    });
    _analyse();
  }

  Future<void> _paste() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text?.trim();
    if (!mounted) return;
    AnalysisTree? tree;
    if (text != null && text.isNotEmpty) {
      try {
        tree = AnalysisTree(Chess.fromSetup(Setup.parseFen(text)));
      } on Exception {
        tree = AnalysisTree.fromPgn(text);
      }
    }
    if (tree == null) {
      _snack(context.t.pasteFailed);
      return;
    }
    _replace(tree, headers: PgnGame.parsePgn(text!).headers);
  }

  String get _pgn => _tree.toPgn(headers: _headers);

  Future<void> _copy(String text, String done) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) _snack(done);
  }

  void _openOptions() {
    showKustSheet<void>(
      context,
      builder: (sheet) => StatefulBuilder(
        builder: (context, setSheet) {
          final t = context.t;
          void update(VoidCallback change) {
            setState(change);
            setSheet(() {});
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KustSheetHeader(title: t.analysisTitle),
              KustToggleRow(
                icon: Icons.bolt_rounded,
                title: t.engineLines,
                subtitle: _canEngine ? t.engineLinesSub : t.notAvailableHere,
                value: _engineOn && _canEngine,
                onChanged: (v) {
                  if (!_canEngine) return;
                  _setEngine(v);
                  setSheet(() {});
                },
              ),
              if (_engineOn && _canEngine)
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
                  child: KustSegmented<int>(
                    value: _lineCount,
                    options: const {1: '1', 2: '2', 3: '3'},
                    onChanged: (n) {
                      update(() {
                        _lineCount = n;
                        _lines.clear();
                      });
                      _save(_prefLines, n);
                      _analyse();
                    },
                  ),
                ),
              KustToggleRow(
                icon: Icons.north_east_rounded,
                title: t.bestArrow,
                value: _bestArrow,
                onChanged: (v) {
                  update(() => _bestArrow = v);
                  _save(_prefBest, v);
                },
              ),
              KustToggleRow(
                icon: Icons.warning_amber_rounded,
                title: t.threatArrow,
                subtitle: t.threatArrowSub,
                value: _threatArrow,
                onChanged: (v) {
                  update(() => _threatArrow = v);
                  _save(_prefThreat, v);
                  if (v) _analyse();
                },
              ),
              KustToggleRow(
                icon: Icons.insights_rounded,
                title: t.moveFeedback,
                value: _feedbackOn,
                onChanged: (v) {
                  update(() => _feedbackOn = v);
                  _save(_prefFeedback, v);
                  if (v) _analyse();
                },
              ),
              const SizedBox(height: 8),
              for (final (icon, label, action)
                  in <(IconData, String, VoidCallback)>[
                    (
                      Icons.add_rounded,
                      t.newAnalysis,
                      () => _replace(AnalysisTree()),
                    ),
                    (Icons.content_paste_rounded, t.pastePgnFen, _paste),
                    (
                      Icons.copy_rounded,
                      t.copyFen,
                      () => _copy(_tree.current.position.fen, t.fenCopied),
                    ),
                    (
                      Icons.copy_all_rounded,
                      t.copyPgn,
                      () => _copy(_pgn, t.pgnCopied),
                    ),
                    (
                      Icons.ios_share_rounded,
                      t.exportGame,
                      () => showExportSheet(
                        this.context,
                        position: _tree.current.position,
                        flipped: _flip,
                        pgn: _pgn,
                      ),
                    ),
                  ])
                KustListRow(
                  divider: false,
                  leading: KustIconTile(icon, size: 36),
                  title: Text(label, style: context.k.rowTitle),
                  onTap: () {
                    Navigator.of(sheet).pop();
                    action();
                  },
                ),
            ],
          );
        },
      ),
    );
  }

  /// The theory from here: each book move and the opening it leads to.
  void _openBook() {
    final book = loadedOpeningBook;
    final position = _tree.current.position;
    final path = _tree.positionsTo(_tree.current);
    final moves = <(NormalMove, String, Opening)>[];
    if (book != null && isBookMove(book, path, path.length - 1)) {
      for (final entry in position.legalMoves.entries) {
        for (final to in entry.value.squares) {
          final move = NormalMove(from: entry.key, to: to);
          if (!position.isLegal(move)) continue;
          final (after, san) = position.makeSan(move);
          final opening = book[openingKey(after)];
          if (opening != null) moves.add((move, san, opening));
        }
      }
    }
    showKustSheet<void>(
      context,
      builder: (sheet) {
        final t = sheet.t;
        final k = sheet.k;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KustSheetHeader(title: t.bookMovesTitle),
            if (moves.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  t.bookEmpty,
                  style: k.body.copyWith(color: k.muted),
                ),
              ),
            for (final (move, san, opening) in moves)
              KustListRow(
                divider: false,
                leading: Container(
                  width: 52,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: squircle(10, color: k.surfaceAlt),
                  child: Text(
                    san,
                    style: k.body.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                title: Text(
                  opening.nameIn(t),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: k.rowTitle,
                ),
                trailing: Icon(Icons.chevron_right_rounded, color: k.muted),
                onTap: () {
                  Navigator.of(sheet).pop();
                  _play(move);
                },
              ),
          ],
        );
      },
    );
  }

  /// Make main line, or delete from here, for a long-pressed move.
  void _openMove(AnalysisNode node) {
    HapticFeedback.selectionClick();
    showKustSheet<void>(
      context,
      builder: (sheet) {
        final t = sheet.t;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KustSheetHeader(title: _numbered(node)),
            if (!node.isMainline)
              KustListRow(
                divider: false,
                leading: const KustIconTile(
                  Icons.vertical_align_top_rounded,
                  size: 36,
                ),
                title: Text(t.promoteLine, style: sheet.k.rowTitle),
                onTap: () {
                  Navigator.of(sheet).pop();
                  setState(() => _tree.promote(node));
                },
              ),
            KustListRow(
              divider: false,
              leading: const KustIconTile(
                Icons.delete_outline_rounded,
                size: 36,
              ),
              title: Text(t.deleteFromHere, style: sheet.k.rowTitle),
              onTap: () {
                Navigator.of(sheet).pop();
                final before = _tree.current;
                _tree.delete(node);
                if (_tree.current != before) {
                  _moved();
                } else {
                  setState(() {});
                }
              },
            ),
          ],
        );
      },
    );
  }

  // ---- Building ----

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final t = context.t;
    final node = _tree.current;
    final position = node.position;
    final lines = _lines[position.fen];
    final best = lines?.firstOrNull;
    final threat = _threats[position.fen];
    final quality = _feedbackOn ? _quality[node] : null;
    final arrows = <({Square from, Square to, Color color})>[
      if (_engineOn && _bestArrow && best != null && best.moves.isNotEmpty)
        _arrow(best.moves.first, kHintArrowColor),
      if (_engineOn && _threatArrow && threat != null)
        _arrow(threat, k.danger.withValues(alpha: 0.85)),
    ];
    final book = loadedOpeningBook;
    final opening = book == null || node.parent == null
        ? null
        : openingOf(book, _tree.positionsTo(node))?.nameIn(t);

    return Scaffold(
      backgroundColor: k.bg,
      body: Column(
        children: [
          KustTopBar(
            title: t.analysisTitle,
            subtitle: _game == null ? null : _subtitle(t),
            leading: KustIconButton(
              icon: Icons.arrow_back_rounded,
              label: t.back,
              onTap: () =>
                  context.canPop() ? context.pop() : context.go('/play'),
            ),
            trailing: [
              KustIconButton(
                icon: Icons.swap_vert_rounded,
                label: t.flipBoard,
                onTap: () => setState(() => _flip = !_flip),
              ),
              KustIconButton(
                icon: Icons.more_horiz_rounded,
                label: t.settings,
                onTap: _openOptions,
              ),
            ],
          ),
          Expanded(
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                    child: _EnginePanel(
                      on: _engineOn && _canEngine,
                      failed: _engineFailed,
                      thinking: _thinking,
                      position: position,
                      lines: lines,
                      count: _lineCount,
                      whiteOnLeft: !_flip,
                      onPlay: _playUci,
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) {
                        // The board as big as it can be while a few rows of
                        // moves stay in sight under it.
                        final side = (box.maxWidth - 16).clamp(
                          0.0,
                          (box.maxHeight - 112).clamp(200.0, double.infinity),
                        );
                        return Column(
                          children: [
                            SizedBox.square(
                              dimension: side,
                              child: PuzzleBoard(
                                position: position,
                                flipped: _flip,
                                interactive: !position.isGameOver,
                                onMove: _play,
                                lastMove: node.move,
                                arrows: arrows,
                                badge: quality == null
                                    ? null
                                    : (
                                        square: _landing(node),
                                        quality: quality,
                                      ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                              child: Text(
                                opening ??
                                    (node.parent == null
                                        ? t.startingPosition
                                        : ''),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: k.caption.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.fromLTRB(
                                  12,
                                  4,
                                  12,
                                  12,
                                ),
                                child: _MoveTree(
                                  tree: _tree,
                                  quality: _feedbackOn ? _quality : const {},
                                  currentKey: _currentMove,
                                  onTap: _goTo,
                                  onLongPress: _openMove,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
                    child: KustActionBar(
                      actions: [
                        KustAction(
                          icon: Icons.menu_book_rounded,
                          label: t.bookButton,
                          onTap: _openBook,
                        ),
                        KustAction(
                          icon: _engineOn
                              ? Icons.bolt_rounded
                              : Icons.bolt_outlined,
                          label: t.engineButton,
                          onTap: _canEngine
                              ? () => _setEngine(!_engineOn)
                              : null,
                        ),
                        KustAction(
                          icon: Icons.chevron_left_rounded,
                          label: t.back,
                          onTap: node.parent == null ? null : _back,
                        ),
                        KustAction(
                          icon: Icons.chevron_right_rounded,
                          label: t.forward,
                          onTap: node.children.isEmpty ? null : _forward,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _subtitle(AppL10n t) {
    final game = _game!;
    final who = game.isLocal ? t.passAndPlay : (game.botName ?? 'Bot');
    return '$who · ${describeResult(game, t)}';
  }

  /// An arrow for an engine move (castling as the king's two steps).
  ({Square from, Square to, Color color}) _arrow(String uci, Color color) => (
    from: Square.parse(uci.substring(0, 2))!,
    to: Square.parse(uci.substring(2, 4))!,
    color: color,
  );

  /// Where the piece of [node]'s move landed: the king's square when
  /// castling, which is stored as the king taking its rook.
  Square _landing(AnalysisNode node) {
    final move = node.move!;
    final before = node.parent!.position.board;
    final piece = before.pieceAt(move.from);
    final target = before.pieceAt(move.to);
    return piece?.role == Role.king && target?.color == piece?.color
        ? castlingDisplaySquare(move.to)
        : move.to;
  }
}

/// "12. Nf3" or "12… Nf6".
String _numbered(AnalysisNode node) =>
    '${node.moveNumber}${node.whiteMoved ? '.' : '…'} ${node.san}';

/// The score, the engine's best lines (tap one to play its first move) and
/// how deep it has looked.
class _EnginePanel extends StatelessWidget {
  const _EnginePanel({
    required this.on,
    required this.failed,
    required this.thinking,
    required this.position,
    required this.lines,
    required this.count,
    required this.whiteOnLeft,
    required this.onPlay,
  });

  final bool on;
  final bool failed;
  final bool thinking;
  final Position position;
  final List<EngineLine>? lines;
  final int count;
  final bool whiteOnLeft;
  final ValueChanged<String> onPlay;

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final t = context.t;
    if (!on) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Text(t.engineOff, style: k.caption),
      );
    }
    final over = position.isGameOver;
    final EvalScore? score = position.isCheckmate
        ? EvalScore(result: position.turn == Side.white ? '0-1' : '1-0')
        : over
        ? const EvalScore(result: '½-½')
        : lines?.firstOrNull?.score;
    final depth = lines?.firstOrNull?.depth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: EvaluationBar(
                score: score,
                height: 22,
                whiteOnLeft: whiteOnLeft,
              ),
            ),
            const SizedBox(width: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (thinking)
                  SizedBox.square(
                    dimension: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: k.muted,
                    ),
                  ),
                const SizedBox(width: 6),
                Text(
                  depth == null ? '' : t.engineDepth(depth),
                  style: k.caption.copyWith(fontSize: 11),
                ),
              ],
            ),
          ],
        ),
        if (failed)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(t.evalUnavailable, style: k.caption),
          )
        else if (!over)
          for (var i = 0; i < count; i++)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: _EngineLineRow(
                position: position,
                line: (lines?.length ?? 0) > i ? lines![i] : null,
                onPlay: onPlay,
              ),
            ),
      ],
    );
  }
}

class _EngineLineRow extends StatelessWidget {
  const _EngineLineRow({
    required this.position,
    required this.line,
    required this.onPlay,
  });

  final Position position;
  final EngineLine? line;
  final ValueChanged<String> onPlay;

  /// The line in SAN with move numbers, up to ten moves.
  static String sanLine(Position start, List<String> moves) {
    final out = StringBuffer();
    var p = start;
    for (final (i, uci) in moves.take(10).indexed) {
      final parsed = Move.parse(uci);
      if (parsed is! NormalMove) break;
      final move = p.normalizeMove(parsed);
      if (!p.isLegal(move)) break;
      if (p.turn == Side.white) {
        out.write('${p.fullmoves}. ');
      } else if (i == 0) {
        out.write('${p.fullmoves}… ');
      }
      final (next, san) = p.makeSan(move);
      out.write('$san ');
      p = next;
    }
    return out.toString().trimRight();
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final l = line;
    final whiteBetter = (l?.score.whiteShare ?? 0.5) >= 0.5;
    return Pressable(
      onTap: l == null || l.moves.isEmpty ? null : () => onPlay(l.moves.first),
      scale: 0.98,
      child: Container(
        height: 30,
        padding: const EdgeInsets.only(right: 10),
        decoration: squircle(10, color: k.surface),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 30,
              alignment: Alignment.center,
              decoration: squircle(
                10,
                color: l == null
                    ? k.surfaceAlt
                    : whiteBetter
                    ? Colors.white
                    : const Color(0xFF3D3D3D),
                side: BorderSide(color: k.line),
              ),
              child: Text(
                l?.score.label ?? '…',
                style: k.caption.copyWith(
                  fontWeight: FontWeight.w800,
                  color: l == null
                      ? k.muted
                      : whiteBetter
                      ? const Color(0xFF17181A)
                      : Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l == null ? '' : sanLine(position, l.moves),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: k.body.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The moves: the main line in bold chips, each variation indented under
/// the move it branches from, a rating beside each rated move.
class _MoveTree extends StatelessWidget {
  const _MoveTree({
    required this.tree,
    required this.quality,
    required this.currentKey,
    required this.onTap,
    required this.onLongPress,
  });

  final AnalysisTree tree;
  final Map<AnalysisNode, MoveQuality> quality;
  final GlobalKey currentKey;
  final ValueChanged<AnalysisNode> onTap;
  final ValueChanged<AnalysisNode> onLongPress;

  @override
  Widget build(BuildContext context) {
    if (tree.root.children.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: _line(context, tree.root.children.first, main: true, depth: 0),
    );
  }

  /// [first] and the moves after it, with the variations on the way.
  List<Widget> _line(
    BuildContext context,
    AnalysisNode first, {
    required bool main,
    required int depth,
  }) {
    final out = <Widget>[];
    var run = <Widget>[];
    var numberNext = true;
    void flush() {
      if (run.isEmpty) return;
      out.add(Wrap(spacing: 2, runSpacing: 4, children: run));
      run = <Widget>[];
    }

    for (AnalysisNode? n = first; n != null;) {
      // The number stays on the same row as its move.
      final chip = _chip(context, n, main: main);
      run.add(
        n.whiteMoved || numberNext
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Number('${n.moveNumber}${n.whiteMoved ? '.' : '…'}'),
                  chip,
                ],
              )
            : chip,
      );
      numberNext = false;
      final siblings = n.parent!.children;
      // The alternatives to this move, in their own indented blocks.
      if (siblings.first == n && siblings.length > 1) {
        flush();
        for (final v in siblings.skip(1)) {
          out.add(
            _Variation(
              depth: depth,
              children: _line(context, v, main: false, depth: depth + 1),
            ),
          );
        }
        numberNext = true;
      }
      n = n.children.firstOrNull;
    }
    flush();
    return out;
  }

  Widget _chip(BuildContext context, AnalysisNode n, {required bool main}) {
    final k = context.k;
    final current = n == tree.current;
    final q = quality[n];
    final showQ =
        q != null &&
        q != MoveQuality.best &&
        q != MoveQuality.excellent &&
        q != MoveQuality.good;
    return GestureDetector(
      key: current ? currentKey : null,
      onLongPress: () => onLongPress(n),
      child: Pressable(
        onTap: () => onTap(n),
        scale: 0.94,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: EdgeInsets.symmetric(horizontal: main ? 8 : 6, vertical: 4),
          decoration: squircle(
            8,
            color: current
                ? k.accent
                : q != null && showQ
                ? q.color.withValues(alpha: 0.14)
                : Colors.transparent,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                n.san!,
                style: (main ? k.body : k.caption).copyWith(
                  fontWeight: main ? FontWeight.w800 : FontWeight.w700,
                  color: current ? k.accentInk : (main ? k.ink : k.muted),
                ),
              ),
              if (showQ) ...[
                const SizedBox(width: 4),
                QualityBadge(quality: q, size: main ? 16 : 14),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const _Number(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, right: 2, top: 5),
    child: Text(text, style: context.k.caption.copyWith(fontSize: 12)),
  );
}

/// A side line, indented under the move it branches from.
class _Variation extends StatelessWidget {
  const _Variation({required this.depth, required this.children});

  final int depth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    return Container(
      margin: EdgeInsets.only(left: depth == 0 ? 6 : 10, top: 4, bottom: 4),
      padding: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: k.line, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
