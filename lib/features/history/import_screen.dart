import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kust/core/net/game_import.dart';
import 'package:kust/core/storage/game_history_store.dart';
import 'package:kust/features/history/history_screen.dart';
import 'package:kust/l10n/app_locale.dart';
import 'package:kust/ui/kust_button.dart';
import 'package:kust/ui/kust_controls.dart';
import 'package:kust/ui/kust_list_row.dart';
import 'package:kust/ui/kust_sheet.dart';
import 'package:kust/ui/kust_text_field.dart';
import 'package:kust/ui/kust_top_bar.dart';
import 'package:kust/ui/tokens.dart';

/// A player's recent games on chess.com or lichess, to open in Review or
/// on the analysis board. They stay out of my history and stats.
class ImportScreen extends StatefulWidget {
  const ImportScreen({super.key, this.importer});

  /// Overrides the sites (for tests).
  final GameImporter? importer;

  @override
  State<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends State<ImportScreen> {
  late final GameImporter _importer = widget.importer ?? GameImporter();
  final TextEditingController _name = TextEditingController();

  ImportSite _site = ImportSite.chessCom;
  List<GameRecord>? _games;
  bool _loading = false;
  String? _error;

  /// Answers to an older search are dropped.
  int _search = 0;

  static String _prefUser(ImportSite site) => 'import_user_${site.name}';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      if (!mounted) return;
      final site = ImportSite.values
          .asNameMap()[prefs.getString('import_site')];
      setState(() => _site = site ?? _site);
      _name.text = prefs.getString(_prefUser(_site)) ?? '';
      // Back for more: the last player's games come at once.
      if (_name.text.isNotEmpty) _find();
    });
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _setSite(ImportSite site) async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _site = site;
      _search++; // a search still running was for the other site
      _loading = false;
      _games = null;
      _error = null;
      _name.text = prefs.getString(_prefUser(site)) ?? '';
    });
    await prefs.setString('import_site', site.name);
  }

  Future<void> _find() async {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    FocusScope.of(context).unfocus();
    final search = ++_search;
    final t = context.t;
    setState(() {
      _loading = true;
      _error = null;
    });
    String? error;
    List<GameRecord>? games;
    try {
      games = await _importer.fetch(_site, name);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefUser(_site), name);
    } on ImportNotFound {
      error = t.importNotFound(name);
    } on DioException catch (e) {
      error = e.response == null ? t.noInternet : t.genericError;
    } catch (_) {
      error = t.genericError;
    }
    if (!mounted || search != _search) return;
    setState(() {
      _loading = false;
      _error = error;
      _games = games;
    });
  }

  void _open(GameRecord game) {
    GameHistoryStore.instance.imported[game.id] = game;
    showKustSheet<void>(
      context,
      builder: (sheet) {
        final t = sheet.t;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KustSheetHeader(
              title: t.vsBot(game.botName ?? '?'),
              subtitle:
                  '${describeResult(game, t)} · ${formatGameDate(game.date)}',
            ),
            KustListRow(
              divider: false,
              leading: const KustIconTile(Icons.insights_rounded, size: 36),
              title: Text(t.reviewButton, style: sheet.k.rowTitle),
              onTap: () {
                Navigator.of(sheet).pop();
                context.push('/review/${game.id}');
              },
            ),
            KustListRow(
              divider: false,
              leading: const KustIconTile(Icons.query_stats_rounded, size: 36),
              title: Text(t.analysisTitle, style: sheet.k.rowTitle),
              onTap: () {
                Navigator.of(sheet).pop();
                context.push('/analysis?game=${game.id}', extra: game);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final t = context.t;
    return Scaffold(
      backgroundColor: k.bg,
      body: Column(
        children: [
          KustTopBar(
            title: t.importGames,
            leading: KustIconButton(
              icon: Icons.arrow_back_rounded,
              label: t.back,
              onTap: () =>
                  context.canPop() ? context.pop() : context.go('/history'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                KustSegmented<ImportSite>(
                  value: _site,
                  options: const {
                    ImportSite.chessCom: 'chess.com',
                    ImportSite.lichess: 'lichess',
                  },
                  onChanged: _setSite,
                ),
                const SizedBox(height: 12),
                KustTextField(
                  controller: _name,
                  maxLength: 40,
                  hint: t.username,
                  icon: Icons.person_search_rounded,
                  action: TextInputAction.search,
                  onSubmitted: (_) => _find(),
                ),
                const SizedBox(height: 12),
                KustButton(
                  label: t.importFind,
                  icon: Icons.search_rounded,
                  onTap: _loading ? null : _find,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(child: _body(context)),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    final k = context.k;
    final t = context.t;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final message =
        _error ?? (_games?.isEmpty ?? false ? t.importNoGames : null);
    final games = _games;
    if (message != null || games == null) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          message ?? t.importHint,
          textAlign: TextAlign.center,
          style: k.body.copyWith(color: k.muted),
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.only(
        bottom: MediaQuery.paddingOf(context).bottom + 24,
      ),
      itemCount: games.length,
      separatorBuilder: (context, _) =>
          Divider(height: 1, thickness: 1, color: k.line),
      itemBuilder: (context, i) {
        final g = games[i];
        return KustListRow(
          divider: false,
          onTap: () => _open(g),
          leading: Container(
            width: 22,
            height: 22,
            decoration: squircle(
              6,
              color: g.playerIsWhite ? Colors.white : const Color(0xFF3D3D3D),
              side: BorderSide(color: k.line),
            ),
          ),
          title: Text(
            '${t.vsBot(g.botName ?? '?')}${g.botElo == null ? '' : ' (${g.botElo})'}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: k.rowTitle,
          ),
          meta: Text(
            [formatGameDate(g.date), ?g.timeControl].join(' · '),
            style: k.caption,
          ),
          trailing: Text(
            describeResult(g, t),
            style: k.body.copyWith(
              color: resultColor(context, g),
              fontWeight: FontWeight.w800,
            ),
          ),
        );
      },
    );
  }
}
