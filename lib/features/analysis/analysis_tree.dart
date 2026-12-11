import 'package:dartchess/dartchess.dart';

/// One position in an analysis: the move that led to it (none at the root)
/// and the moves tried from it. The first child is the main line.
class AnalysisNode {
  AnalysisNode._(this.parent, this.move, this.san, this.position);

  final AnalysisNode? parent;
  final NormalMove? move;
  final String? san;
  final Position position;
  final List<AnalysisNode> children = [];

  /// Moves from the start of the analysis (the root is 0).
  int get ply => parent == null ? 0 : parent!.ply + 1;

  /// White's move number of this move ("12" in 12. Nf3 or 12... Nf6).
  int get moveNumber => parent!.position.fullmoves;

  bool get whiteMoved => parent!.position.turn == Side.white;

  /// On the main line: every move to it is its parent's first child.
  bool get isMainline =>
      parent == null || (parent!.children.first == this && parent!.isMainline);
}

/// The moves of an analysis, with variations, and where the board is.
class AnalysisTree {
  AnalysisTree([Position? start])
    : root = AnalysisNode._(null, null, null, start ?? Chess.initial) {
    current = root;
  }

  /// [uciMoves] as the main line, from the start (as a game is stored).
  factory AnalysisTree.fromMoves(List<String> uciMoves, {Position? start}) {
    final tree = AnalysisTree(start);
    for (final uci in uciMoves) {
      final move = Move.parse(uci);
      if (move is! NormalMove || tree.play(move) == null) break;
    }
    tree.current = tree.root;
    return tree;
  }

  /// A PGN with its variations, or null when it holds no legal move and
  /// no position.
  static AnalysisTree? fromPgn(String pgn) {
    final game = PgnGame.parsePgn(pgn);
    final Position start;
    try {
      start = PgnGame.startingPosition(game.headers);
    } on Exception {
      return null; // a broken FEN header
    }
    final tree = AnalysisTree(start);
    void walk(PgnNode<PgnNodeData> from, AnalysisNode at) {
      for (final child in from.children) {
        final move = at.position.parseSan(child.data.san);
        if (move is! NormalMove) continue;
        tree.current = at;
        final next = tree.play(move);
        if (next != null) walk(child, next);
      }
    }

    walk(game.moves, tree.root);
    tree.current = tree.root;
    if (tree.root.children.isEmpty && !game.headers.containsKey('FEN')) {
      return null;
    }
    return tree;
  }

  final AnalysisNode root;
  late AnalysisNode current;

  /// Plays [move] from the current position: the existing line when it was
  /// tried before, else a new variation (the main line when it is the
  /// first). Null when the move is not legal.
  AnalysisNode? play(NormalMove move) {
    final position = current.position;
    final normal = position.normalizeMove(move);
    if (normal is! NormalMove || !position.isLegal(normal)) return null;
    for (final child in current.children) {
      if (child.move == normal) return current = child;
    }
    final (after, san) = position.makeSan(normal);
    final child = AnalysisNode._(current, normal, san, after);
    current.children.add(child);
    return current = child;
  }

  /// One move back; null at the start.
  AnalysisNode? back() =>
      current.parent == null ? null : current = current.parent!;

  /// One move on along the line being looked at; null at its end.
  AnalysisNode? forward() =>
      current.children.isEmpty ? null : current = current.children.first;

  void toStart() => current = root;

  void toEnd() {
    while (forward() != null) {}
  }

  /// The moves from the start to [node], oldest first (no root).
  List<AnalysisNode> pathTo(AnalysisNode node) {
    final path = <AnalysisNode>[];
    for (AnalysisNode? n = node; n?.parent != null; n = n.parent) {
      path.add(n!);
    }
    return path.reversed.toList();
  }

  /// The positions from the start to [node], for the openings book.
  List<Position> positionsTo(AnalysisNode node) => [
    root.position,
    for (final n in pathTo(node)) n.position,
  ];

  /// Makes the line through [node] the main one at every branch on the way.
  void promote(AnalysisNode node) {
    for (AnalysisNode? n = node; n?.parent != null; n = n.parent) {
      final siblings = n!.parent!.children;
      siblings
        ..remove(n)
        ..insert(0, n);
    }
  }

  /// Removes [node] and everything after it; the board goes to its parent
  /// when it was showing one of them.
  void delete(AnalysisNode node) {
    final parent = node.parent;
    if (parent == null) return;
    for (AnalysisNode? n = current; n != null; n = n.parent) {
      if (n == node) {
        current = parent;
        break;
      }
    }
    parent.children.remove(node);
  }

  /// The FEN the analysis starts from, unless it is the usual start.
  String? get startFen =>
      root.position.fen == Chess.initial.fen ? null : root.position.fen;

  /// The whole analysis as PGN, variations included.
  String toPgn({Map<String, String> headers = const {}}) {
    final pgnRoot = PgnNode<PgnNodeData>();
    void copy(AnalysisNode from, PgnNode<PgnNodeData> to) {
      for (final child in from.children) {
        final node = PgnChildNode(PgnNodeData(san: child.san!));
        to.children.add(node);
        copy(child, node);
      }
    }

    copy(root, pgnRoot);
    final start = startFen;
    return PgnGame(
      headers: {
        ...PgnGame.defaultHeaders(),
        ...headers,
        if (start != null) ...{'SetUp': '1', 'FEN': start},
      },
      moves: pgnRoot,
      comments: const [],
    ).makePgn();
  }
}
