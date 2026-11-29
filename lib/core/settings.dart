import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kust/core/board_theme.dart';
import 'package:kust/core/piece_set.dart';
import 'package:kust/features/game/chess/sound_service.dart';

/// User-facing preferences. Backed by SharedPreferences.
class AppSettings {
  AppSettings._();
  static final AppSettings instance = AppSettings._();

  /// The app is dark only for now, like chess.com. The light theme and the
  /// Appearance setting stay in the code: set this to false to bring them
  /// back.
  static const bool forceDark = true;

  final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.system);
  final ValueNotifier<bool> sound = ValueNotifier(true);
  final ValueNotifier<bool> haptics = ValueNotifier(true);
  final ValueNotifier<BoardTheme> boardTheme = ValueNotifier(
    BoardTheme.defaultTheme,
  );

  final ValueNotifier<PieceSet> pieceSet = ValueNotifier(PieceSet.defaultSet);

  /// Castling by tapping (or dropping on) the rook, as well as the square
  /// the king lands on.
  final ValueNotifier<bool> castleOnRook = ValueNotifier(false);

  /// Queuing a move while the bot thinks; it is played as soon as the bot
  /// has moved, if it is still legal.
  final ValueNotifier<bool> premoves = ValueNotifier(true);

  /// Bots remark on the game now and then.
  final ValueNotifier<bool> botChat = ValueNotifier(true);

  /// The language picked in settings: `en`, `ru` or `tk`, or null to follow
  /// the phone.
  final ValueNotifier<String?> language = ValueNotifier(null);

  /// Puzzles to solve each day, picked in onboarding (3, 5, 10 or 15).
  final ValueNotifier<int> puzzleGoal = ValueNotifier(5);

  SharedPreferences? _prefs;

  Future<void> load() async {
    final prefs = _prefs = await SharedPreferences.getInstance();
    themeMode.value = switch (prefs.getString('theme_mode')) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    final lang = prefs.getString('language');
    language.value = const {'en', 'ru', 'tk'}.contains(lang) ? lang : null;
    sound.value = prefs.getBool('sound_enabled') ?? true;
    haptics.value = prefs.getBool('haptics_enabled') ?? true;
    boardTheme.value = BoardTheme.fromName(prefs.getString('board_theme'));
    pieceSet.value = PieceSet.fromName(prefs.getString('piece_set'));
    castleOnRook.value = prefs.getBool('castle_on_rook') ?? false;
    premoves.value = prefs.getBool('premoves_enabled') ?? true;
    botChat.value = prefs.getBool('bot_chat') ?? true;
    puzzleGoal.value = prefs.getInt('puzzle_goal') ?? 5;
    _apply();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    await _prefs?.setString('theme_mode', mode.name);
  }

  Future<void> setLanguage(String? code) async {
    language.value = code;
    if (code == null) {
      await _prefs?.remove('language');
    } else {
      await _prefs?.setString('language', code);
    }
  }

  Future<void> setSound(bool value) async {
    sound.value = value;
    _apply();
    await _prefs?.setBool('sound_enabled', value);
  }

  Future<void> setHaptics(bool value) async {
    haptics.value = value;
    _apply();
    await _prefs?.setBool('haptics_enabled', value);
  }

  Future<void> setBoardTheme(BoardTheme theme) async {
    boardTheme.value = theme;
    await _prefs?.setString('board_theme', theme.name);
  }

  Future<void> setPieceSet(PieceSet set) async {
    pieceSet.value = set;
    await _prefs?.setString('piece_set', set.name);
  }

  Future<void> setCastleOnRook(bool value) async {
    castleOnRook.value = value;
    await _prefs?.setBool('castle_on_rook', value);
  }

  Future<void> setPremoves(bool value) async {
    premoves.value = value;
    await _prefs?.setBool('premoves_enabled', value);
  }

  Future<void> setPuzzleGoal(int value) async {
    puzzleGoal.value = value;
    await _prefs?.setInt('puzzle_goal', value);
  }

  Future<void> setBotChat(bool value) async {
    botChat.value = value;
    await _prefs?.setBool('bot_chat', value);
  }

  void _apply() {
    SoundService.instance.soundEnabled = sound.value;
    SoundService.instance.hapticsEnabled = haptics.value;
  }
}
