# Küşt

![Küşt - Improve, Learn moreover Practice your chess](https://raw.githubusercontent.com/Shapak-Apps/kust/main/docs/banner.png)

Küşt means chess in Turkmen. It is an open-source chess app for Android and iOS, built with Flutter, that tries to teach you something every game instead of just beating you.

It is also a case study: one author's ideas and system design, built with AI. The author decides what the app should be and how its parts fit together. The AI writes the code, the tests and, occasionally, a confident mistake that the author catches. Every change goes through an issue, a branch and a pull request. We are as surprised as you are that it works.

## A last word from the author

This is where I stop. Küşt was a chess app made in Turkmen, for people like me, and I put everything I had into it: bots with a personality, lessons, puzzles woven into a carpet, online games with friends, chat, game review, an analysis board and importing games from chess.com and lichess. I did my best.

I have decided to move on to other things instead of polishing this one forever. The project is no longer maintained: no new features, no fixes, no answers to issues. The last release is version 6.7.1.

**Everything here is free to use.** Take the code, the ideas, the design, the translations, the puzzles. Learn from it, fork it, ship your own app from it. A mention of where it came from would be nice, but that is up to you. The only conditions are the licences below, which come from the parts Küşt is built on.

Thank you to everyone who played, tested, sent screenshots of bugs and argued about Turkmen words with me. Sag boluň.

— Merdan

## What it does

- **Bots with a personality.** Nine opponents from 400 to 2000 Elo. They run on Stockfish, weakened like a person would be: clean openings, shaky middlegames, calm endgames, and no blunders from 1000 up. They think for a human amount of time and talk back.
- **Pass and play.** One phone, two people, optional clocks, pause and abort. No engine, no excuses.
- **Move feedback and review.** Practice mode rates every move from brilliant to blunder, shows hints, undo and a live arrow to the best move. After a game, a review shows accuracy for both sides, who was winning when, and the moves worth learning from.
- **Lessons.** Eleven short lessons from the first pawn move to simple checkmates, played on the board. A new player lands on the first one after setup.
- **Puzzles woven into a carpet.** Five levels of twenty, one traditional Turkmen göl per level, plus a daily puzzle with a streak and a coach.
- **History and replay.** Every game is saved. Step through it with evaluation and best-move arrows, run an analysis, export it as PNG, FEN or PGN.
- **The small things.** Drag and drop, premoves, castling on the rook, four piece sets, sounds and haptics, achievements, a rating that moves.
- **Three languages.** English, Russian and Turkmen. The app follows the phone, and a Turkish phone gets Turkmen.
- **Online with friends.** Accounts, friends, live games with clocks, chat and in-app notifications.
- **Analysis board and import.** Engine lines, variations, threat arrows, and your chess.com or lichess games brought in for review.
- **Dark, portrait, works offline.** Everything except online play works without an account or a connection.

## How it is built

| Part | Job |
| --- | --- |
| dartchess | Owns the game: position, legal moves, FEN and PGN |
| Stockfish | Plays the bots, gives hints, evaluates and rates moves |
| Riverpod, go_router | State and navigation |
| Hive, shared_preferences | Ratings, puzzle progress, history, settings |

The rule that keeps it sane: Stockfish never decides what is legal. `dartchess` owns the game, and the engine only sees FEN strings. Bots search at full strength, then a policy picks a move the way a player of that rating would. Game results are stored as data, not as sentences, which is how three languages fit in one app.

Stockfish runs on Android and iOS. Anywhere else, or if the engine fails, Küşt offers pass and play instead of freezing.

## Run it

You need the Flutter SDK, Git, and an Android or iOS device or emulator.

```bash
git clone https://github.com/Shapak-Apps/kust.git
cd kust
python3 tools/pack_nnue.py   # one time: downloads and packs the engine networks
flutter pub get
flutter run
```

The two NNUE networks (about 110 MB) ship inside the app so bots work offline, but they are not committed to git. `tools/pack_nnue.py` fetches them from `data.stockfishchess.org`, checks their hashes and packs them into `assets/engine/`, which is git-ignored. Without them the app still builds and offers pass and play.

Release builds are signed with `android/key.properties`, which is not committed:

```properties
storeFile=../upload-keystore.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

Without that file a release build falls back to the debug key. Never publish such a build.

```bash
flutter build apk --release --split-per-abi
```

## Connect to the server

Builds talk to the live server at `https://kust.merdanusa.online` (accounts, players list, live presence); a guest plays fully offline either way. To use another server, such as one on your computer, set it with compile-time defines:

```bash
cp env/dev.example.json env/dev.json
flutter run --dart-define-from-file=env/dev.json
```

`API_URL` is the server base: the deployed server's address, or for one running on your computer `http://10.0.2.2:8080` in the Android emulator, `http://localhost:8080` in the iOS simulator. On a real Android phone over USB, forward the port with `adb reverse tcp:8080 tcp:8080` and use `http://127.0.0.1:8080` (`10.0.2.2` only exists inside the emulator). `WS_URL` is optional and defaults to `API_URL` with `ws` or `wss` and `/v1/ws`. Leave both out and the app uses the live server, `https://kust.merdanusa.online`; `--dart-define=API_URL=` (empty) turns networking off. Tests never connect. `env/dev.json` is git-ignored.

## Translations

Texts live in `lib/l10n/app_en.arb`, `app_ru.arb` and `app_tk.arb`. Turkmen strings that need a native speaker's eye are listed in `l10n/REVIEW_tk.md`.

## Working on it

The project is not maintained, so pull requests here will not be reviewed. Fork it and make it yours. Format and test first:

```bash
dart format .
flutter test
```

Chess has more edge cases than it looks. Changes to chess logic should come with tests: check, checkmate, castling, en passant, promotion, repetition, the fifty-move rule.

## License

Free to use under the GNU General Public License v3.0, see [LICENSE](LICENSE). The GPL comes from Stockfish: an app that ships it must stay open source. Küşt uses [Stockfish](https://stockfishchess.org/) and [dartchess](https://pub.dev/packages/dartchess), both GPL-3.0, and [Flutter](https://flutter.dev/). Follow the licence and attribution terms of each.
