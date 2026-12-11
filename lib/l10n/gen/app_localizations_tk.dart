// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkmen (`tk`).
class AppL10nTk extends AppL10n {
  AppL10nTk([String locale = 'tk']) : super(locale);

  @override
  String get navPlay => 'Oýna';

  @override
  String get navPuzzles => 'Meseleler';

  @override
  String get navHistory => 'Oýunlarym';

  @override
  String get settings => 'Sazlamalar';

  @override
  String get achievements => 'Baýraklar';

  @override
  String get cont => 'Dowam et';

  @override
  String get back => 'Yza';

  @override
  String get forward => 'Öňe';

  @override
  String get start => 'Başy';

  @override
  String get end => 'Soňy';

  @override
  String get retry => 'Gaýtala';

  @override
  String get tryAgain => 'Täzeden synanyşyň';

  @override
  String get delete => 'Poz';

  @override
  String get keep => 'Sakla';

  @override
  String get close => 'Ýap';

  @override
  String get options => 'Saýlawlar';

  @override
  String get youName => 'Siz';

  @override
  String get whiteName => 'Ak';

  @override
  String get blackName => 'Gara';

  @override
  String get random => 'Tapawudy ýok';

  @override
  String get play => 'Oýna';

  @override
  String eloValue(int elo) {
    return '$elo Elo';
  }

  @override
  String get passAndPlay => 'Iki oýunçy';

  @override
  String vsBot(String name) {
    return '$name garşy';
  }

  @override
  String get gameStartTitle => 'Oýun başlaýar';

  @override
  String get whiteMovesFirst => 'Ak başlaýar';

  @override
  String get youPlayAsWhite => 'Siz Ak bilen oýnaýarsyňyz';

  @override
  String get youPlayAsBlack => 'Siz Gara bilen oýnaýarsyňyz';

  @override
  String get engineUnavailable => 'Motor elýeterli däl';

  @override
  String get engineCouldNotStart =>
      'Küşt motory başlamady. Täzeden synanyşyň ýa-da dostuňyz bilen şu enjamda oýnaň.';

  @override
  String get botsNotSupported =>
      'Botlar bilen oýnamak bu enjamda goldanylmaýar.';

  @override
  String get playLocallyInstead => 'Şu enjamda oýnaň';

  @override
  String get abortTitle => 'Bu oýundan çykaýynmy?';

  @override
  String get abortSubtitle => 'Oýun netijesiz gutarar.';

  @override
  String get abort => 'Çyk';

  @override
  String get keepPlaying => 'Oýny dowam et';

  @override
  String get continueLater => 'Soňra dowam et';

  @override
  String get resignTitle => 'Bu oýny tabşyrýarsyňyzmy?';

  @override
  String get resignSubtitle => 'Oýun gutarar we ýeňiliş hasaplanar.';

  @override
  String resignLocalTitle(String name) {
    return '$name oýny tabşyrýarmy?';
  }

  @override
  String resignLocalSubtitle(String winner) {
    return 'Oýun gutarar. $winner ýeňiji bolar.';
  }

  @override
  String get resign => 'Oýny tabşyr';

  @override
  String get leaveGame => 'Oýundan çyk';

  @override
  String get exportGame => 'Oýny eksport et';

  @override
  String get showResult => 'Netijäni görkez';

  @override
  String get resultCheckmate => 'Şahmat';

  @override
  String get resultDraw => 'Deňe deň';

  @override
  String get resultTimeOut => 'Wagt gutardy';

  @override
  String get resultGameOver => 'Oýun gutardy';

  @override
  String wonTheGame(String name) {
    return '$name ýeňdi.';
  }

  @override
  String get gameDrawn => 'Oýun deňe deň gutardy.';

  @override
  String get gameEndedOnTime => 'Oýun wagt boýunça gutardy.';

  @override
  String get youResigned => 'Siz oýny tabşyrdyňyz.';

  @override
  String get endStalemate => 'Pat sebäpli deňe deň.';

  @override
  String get endFiftyMove => '50 göçüm düzgüni boýunça deňe deň.';

  @override
  String get endInsufficient => 'Material ýeterlik däl, deňe deň.';

  @override
  String get endRepetition => 'Üç gezek gaýtalanma sebäpli deňe deň.';

  @override
  String endTimeWon(String name) {
    return '$name wagt boýunça ýeňdi.';
  }

  @override
  String get endTimeNoMate =>
      'Wagt gutardy, emma garşydaş şahmat edip bilmeýär.';

  @override
  String get lobby => 'Baş sahypa';

  @override
  String get rematch => 'Ýene oýna';

  @override
  String ratingChange(int rating, String change) {
    return 'Reýting $rating ($change)';
  }

  @override
  String accuracyValue(String value) {
    return 'Takyklyk $value%';
  }

  @override
  String get analyzingYourMoves => 'Göçümleriňiz seljerilýär…';

  @override
  String get thinking => 'pikirlenýär';

  @override
  String invite1(String name) {
    return '$name oýna çagyrylýar…';
  }

  @override
  String invite2(String name) {
    return '$name oturýar…';
  }

  @override
  String get invite3 => 'Tagta taýýarlanýar…';

  @override
  String invite4(String name) {
    return '$name taýýarlanýar…';
  }

  @override
  String get takeBack => 'Yza al';

  @override
  String get pause => 'Bes et';

  @override
  String get resume => 'Dowam et';

  @override
  String get hint => 'Kömek';

  @override
  String analyzingMove(String san) {
    return '$san seljerilýär…';
  }

  @override
  String get pausedTitle => 'Bes edildi';

  @override
  String get tapToResume => 'Dowam etmek üçin basyň';

  @override
  String get pausedSemantics => 'Bes edildi. Dowam etmek üçin basyň';

  @override
  String promoteTo(String piece) {
    return '$piece bolup öwrül';
  }

  @override
  String get cancelPromotion => 'Öwrülişigi ýatyr';

  @override
  String get pieceQueen => 'Wezir';

  @override
  String get pieceRook => 'Gala';

  @override
  String get pieceBishop => 'Pil';

  @override
  String get pieceKnight => 'At';

  @override
  String get noMovesYet => 'Heniz göçüm ýok';

  @override
  String get dismiss => 'Ýap';

  @override
  String get gameOptions => 'Oýun saýlawlary';

  @override
  String get evalBar => 'Baha ölçegi';

  @override
  String get evalBarSub => 'Kimiň ýagdaýynyň gowudygyny görkezýär';

  @override
  String get moveFeedback => 'Göçüm bahasy';

  @override
  String get moveFeedbackSub => 'Her göçümiňizi bahalandyrýar';

  @override
  String get showBest => 'Iň gowusyny görkez';

  @override
  String get showBestSub => 'Häzirki ýagdaýda iň gowy göçüme ok';

  @override
  String get boardImage => 'Tagta suraty';

  @override
  String get boardImageSub => 'Ýagdaýy PNG hökmünde paýlaşyň';

  @override
  String get copyFen => 'FEN göçür';

  @override
  String get copyFenSub => 'Islendik küşt programmasy üçin';

  @override
  String get copyPgn => 'PGN göçür';

  @override
  String get copyPgnSub => 'Oýnuň ähli göçümleri';

  @override
  String get sharePgn => 'PGN paýlaş';

  @override
  String get sharePgnSub => 'Oýny başga programma iber';

  @override
  String get fenCopied => 'FEN göçürildi';

  @override
  String get pgnCopied => 'PGN göçürildi';

  @override
  String get qBrilliant => 'Haýran galdyryjy';

  @override
  String get qGreat => 'Ajaýyp';

  @override
  String get qBest => 'Takyk';

  @override
  String get qExcellent => 'Dogry göçüm';

  @override
  String get qGood => 'Gowy';

  @override
  String get qBook => 'Teoriýa';

  @override
  String get qInaccuracy => 'Gowşak';

  @override
  String get qMistake => 'Ýalňyşlyk';

  @override
  String get qMiss => 'Elden gidirme';

  @override
  String get qBlunder => 'Erbet';

  @override
  String bannerBrilliant(String played) {
    return '$played · haýran galdyryjy göçüm';
  }

  @override
  String bannerGreat(String played) {
    return '$played · ajaýyp göçüm';
  }

  @override
  String bannerBest(String played) {
    return '$played · takyk göçüm';
  }

  @override
  String bannerBook(String played) {
    return '$played · teoriýa göçümi';
  }

  @override
  String bannerExcellent(String played, String best) {
    return '$played dogry göçümdi · iň gowusy $best';
  }

  @override
  String bannerGood(String played, String best) {
    return '$played gowudy · iň gowusy $best';
  }

  @override
  String bannerInaccuracy(String played, String best) {
    return '$played gowşakdy · iň gowusy $best';
  }

  @override
  String bannerMistake(String played, String best) {
    return '$played ýalňyşlykdy · iň gowusy $best';
  }

  @override
  String bannerMiss(String played, String best) {
    return '$played elden gidirmedi · iň gowusy $best';
  }

  @override
  String bannerBlunder(String played, String best) {
    return '$played erbetdi · iň gowusy $best';
  }

  @override
  String get welcomeTitle => 'Küşt-e hoş geldiňiz';

  @override
  String get welcomeSub =>
      'Botlar bilen oýnaň, meseleleri çözüň we her göçümde gowulaşyň.';

  @override
  String get letsPlay => 'Oýnalyň';

  @override
  String get challengeBot => 'Bot bilen güýç synanyşyň';

  @override
  String get newStudents => 'Türkmenistandan täze okuwçylar';

  @override
  String helloName(String name) {
    return 'Salam, $name';
  }

  @override
  String get readyForGame => 'Oýna taýynmysyňyz?';

  @override
  String ratingBots(int rating, int beaten, int total) {
    return 'Reýting $rating · Ýeňilen botlar: $beaten/$total';
  }

  @override
  String get playAGame => 'Oýun oýnaň';

  @override
  String get pickOpponent => 'Garşydaşyňyzy saýlaň';

  @override
  String get eloShows => 'Elo olaryň oýun güýjüni görkezýär';

  @override
  String get playAs => 'Oýnaýan tarapyňyz';

  @override
  String get selectOpponent => 'Garşydaş saýlaň';

  @override
  String playBot(String name) {
    return '$name bilen oýnaň';
  }

  @override
  String get youMoveFirst => 'Ilki siz göçýärsiňiz';

  @override
  String botMovesFirst(String name) {
    return '$name ilki göçýär';
  }

  @override
  String get letFateDecide => 'Kysmat saýlasyn';

  @override
  String get blitz => 'Blis';

  @override
  String get rapid => 'Rapid';

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String get timeControl => 'Wagt dolandyryşy';

  @override
  String get timeControlSub => 'Her oýunçynyň wagty näçe?';

  @override
  String get noClock => 'Sagatsyz';

  @override
  String get noClockSub => 'Wagt çäklendirmesiz oýun';

  @override
  String get startGame => 'Oýuna başlaň';

  @override
  String get newGame => 'Täze oýun';

  @override
  String get playWithBots => 'Botlar bilen oýnaň';

  @override
  String get playWithBotsSub => 'Botlarymyz bilen güýç synanyşyň';

  @override
  String get playLocally => 'Şu enjamda oýnaň';

  @override
  String get playLocallySub => 'Bir enjamda iki oýunçy';

  @override
  String get practiceMode => 'Türgenleşik';

  @override
  String get practiceModeSub =>
      'Göçümi yza almaga, kömege we göçüm bahasyny görkezmäge rugsat berýär';

  @override
  String get practiceTag => 'Türgenleşik';

  @override
  String get appearance => 'Daşky görnüş';

  @override
  String get themeAuto => 'Awto';

  @override
  String get themeLight => 'Açyk';

  @override
  String get themeDark => 'Garaňky';

  @override
  String get boardSection => 'Tagta';

  @override
  String get piecesSection => 'Daşlar';

  @override
  String get movesSection => 'Göçümler';

  @override
  String get castleOnRook => 'Rokirowkany gala basyp ediň';

  @override
  String get castleOnRookSub =>
      'Rokirowka etmek üçin şa, soňra onuň galasyna basyň';

  @override
  String get premoves => 'Öň göçümler';

  @override
  String get premovesSub => 'Bot pikirlenýärkä indiki göçümiňizi nobata goýuň';

  @override
  String get feedbackSection => 'Seslenme';

  @override
  String get soundEffects => 'Ses effektleri';

  @override
  String get haptics => 'Titreme';

  @override
  String boardThemeSemantics(String theme) {
    return '$theme tagta';
  }

  @override
  String pieceSetSemantics(String set) {
    return '$set çöpler';
  }

  @override
  String get boardBrown => 'Goňur';

  @override
  String get boardGreen => 'Ýaşyl';

  @override
  String get boardDarkBlue => 'Goýy gök';

  @override
  String get boardWood => 'Agaç';

  @override
  String get boardSoft => 'Ýumşak';

  @override
  String get pieceClassic => 'Klassiki';

  @override
  String get pieceShaded => 'Kölegeli';

  @override
  String get pieceGraphite => 'Grafit';

  @override
  String get pieceBrushed => 'Çotgalanan';

  @override
  String get pieceFlat => 'Tekiz';

  @override
  String get histNoGames => 'Heniz oýun ýok';

  @override
  String get histNoGamesSub =>
      'Gutarylan oýunlar şu ýerde görünýär, şonuň üçin olary gaýtadan görüp bilersiňiz.';

  @override
  String get deleteGameTitle => 'Bu oýny pozmalymy?';

  @override
  String get deleteGameSub => 'Ol Oýunlarym sahypasyndan aýrylar.';

  @override
  String get resultWhiteWon => 'Ak ýeňdi';

  @override
  String get resultBlackWon => 'Gara ýeňdi';

  @override
  String get resultWin => 'Ýeňiş';

  @override
  String get resultLoss => 'Ýeňiliş';

  @override
  String get today => 'Şu gün';

  @override
  String get yesterday => 'Düýn';

  @override
  String get monthsShort =>
      'Ýan,Few,Mart,Apr,Maý,Iýun,Iýul,Awg,Sen,Okt,Noý,Dek';

  @override
  String dateShort(String month, int day) {
    return '$day $month';
  }

  @override
  String get semGamePassPlay => 'Iki oýunçy';

  @override
  String semGameVsBot(String name) {
    return '$name garşy oýun';
  }

  @override
  String semAccuracy(String value) {
    return 'takyklyk $value göterim';
  }

  @override
  String get analysisUnavailable => 'Seljerme häzir bu enjamda elýeterli däl';

  @override
  String get retryAnalysis => 'Seljermäni gaýtalaň';

  @override
  String get analyzeGame => 'Bu oýny seljeriň';

  @override
  String get gameTitle => 'Oýun';

  @override
  String get replaySettings => 'Gaýtadan görmegiň sazlamalary';

  @override
  String get evalBarReplaySub =>
      'Her göçümde kimiň ýagdaýynyň gowudygyny görkezýär';

  @override
  String get moveFeedbackReplaySub =>
      'Gezip çykanyňyzda her göçümi bahalandyrýar';

  @override
  String get showBestReplaySub => 'Başga göçüm edilen bolsa, iň gowy göçüme ok';

  @override
  String get notAvailableHere => 'Bu enjamda elýeterli däl';

  @override
  String get evalUnavailable => 'Baha häzir elýeterli däl';

  @override
  String get gameNotFound => 'Bu oýun tapylmady.';

  @override
  String get backToHistory => 'Oýunlarym sahypasyna gaýdyň';

  @override
  String puzzleN(int n) {
    return 'Mesele $n';
  }

  @override
  String get allPuzzles => 'Ähli meseleler';

  @override
  String get puzzleCouldNotLoad => 'Meseläni ýükläp bolmady';

  @override
  String get puzzlesCouldNotLoad => 'Meseleleri ýükläp bolmady';

  @override
  String get noPuzzlesAvailable => 'Heniz mesele ýok';

  @override
  String get noPuzzlesYet => 'Heniz mesele ýok. Ýakynda gaýdyp geliň.';

  @override
  String get puzzleSolved => 'Mesele çözüldi!';

  @override
  String get solutionShown => 'Çözgüt görkezildi';

  @override
  String get notThatOne => 'Bu däl';

  @override
  String get whiteToMove => 'Akyň göçümi';

  @override
  String get blackToMove => 'Garanyň göçümi';

  @override
  String get backToPuzzles => 'Meselelere gaýdyň';

  @override
  String get solution => 'Çözgüt';

  @override
  String get nextPuzzle => 'Indiki mesele';

  @override
  String get nextLevel => 'Indiki derejä';

  @override
  String themeMateIn(int n) {
    return '$n göçümde şahmat';
  }

  @override
  String get themeFork => 'Wilka';

  @override
  String get themePin => 'Baglanma';

  @override
  String get themeEndgame => 'Ahyrky oýun';

  @override
  String get themeWinMaterial => 'Material ýeňmek';

  @override
  String get loomMate1 => 'Şahmat 1';

  @override
  String get loomMate2 => 'Şahmat 2';

  @override
  String get loomForks => 'Wilkalar';

  @override
  String get loomPins => 'Baglanmalar';

  @override
  String get loomEndgames => 'Ahyrky oýunlar';

  @override
  String get puzzlesAllWoven => 'Ähli meseleler dokaldy!';

  @override
  String puzzlesNext(String theme) {
    return 'Indiki: $theme';
  }

  @override
  String get puzzlesMoreSoon => 'Täzeleri ýakynda goşular.';

  @override
  String get reviewPuzzles => 'Meseleleri gaýtalaň';

  @override
  String get statRating => 'REÝTING';

  @override
  String get statKnots => 'MESELELER';

  @override
  String get statBest => 'IŇ GOWY';

  @override
  String puzzlesSolvedOf(String theme, int solved, int total) {
    return '$theme · $solved/$total çözüldi';
  }

  @override
  String loomProgress(String theme, int done, int total) {
    return '$theme, $done/$total düwün dokaldy';
  }

  @override
  String get levelWoven => 'Dokaldy ✓';

  @override
  String levelKnots(int done, int total) {
    return '$done/$total düwün';
  }

  @override
  String get levelNotStarted => 'Başlanmady';

  @override
  String get levelComingSoon => 'Ýakynda';

  @override
  String golWovenSem(String tribe) {
    return '$tribe göl dokaldy';
  }

  @override
  String golWoven(String tribe) {
    return '$tribe göl dokaldy';
  }

  @override
  String golWholeCarpet(int knots) {
    return '$knots/$knots düwün. Tutuş haly taýýar.';
  }

  @override
  String golNext(int knots, String next) {
    return '$knots/$knots düwün. Indiki göl: $next.';
  }

  @override
  String get dailyPuzzle => 'Günüň meselesi';

  @override
  String get solvedToday => 'Şu gün çözüldi';

  @override
  String get dailySolved => 'çözüldi';

  @override
  String dailyStreakSem(String days) {
    return 'yzygiderlilik: $days';
  }

  @override
  String get coachMateIn1 =>
      'Bir göçüm oýny gutarýar. Ony görýärsiňizmi?\nHut şu wagt şahmat edýän göçümi tapyň.\nŞanyň çykar ýoly ýok. Gapyny ýapyň!';

  @override
  String get coachMateIn2 =>
      'Iki göçümde şahmat edip bilersiňizmi?\nKüşt ýa-da güýçli haýbat bilen başlaň.\nŞahmata iki göçüm. Haýsysy birinji?';

  @override
  String get coachMateIn3 =>
      'Üç göçümde şahmat. Mejbur edýän göçümler hakda pikir ediň.\nÖň küştler, soň şanyň nirä gidýändigine seret.';

  @override
  String get coachFork =>
      'Bir wagtyň özünde iki çöpe hüjüm edýän göçümi tapyň.\nWilka görýärsiňizmi?\nBir çöp, iki nyşan. Ol nirä düşýär?';

  @override
  String get coachPin =>
      'Bir çöp gozgalyp bilmeýär. Muny ulanyp bilersiňizmi?\nBaglanan çöpi tapyň we basyşy artdyryň.\nŞasynyň öňünde näme gysylyp galdy?';

  @override
  String get coachEndgame =>
      'Az çöp, uly pikirler. Howlukmaň.\nAhyrky oýunda şa — söweşiji.\nÄhtiýatly göçümler muny ýeňýär.';

  @override
  String get coachGeneric =>
      'Ilki küştleri, alyşlary we haýbatlary gözläň.\nNäme goragsyz? Howlukmaň.\nIň gowy göçüm adatça mejbur edýär.';

  @override
  String get coachWrong =>
      'Ýakyn, ýöne däl. Başga göçüm synanyşyň.\nBu däl. Küştler we alyşlar hakda pikir ediň.\nHm, ýene seredip görüň. Siz edip bilersiňiz!\nMuňa garşydaş sypýar. Başga näme bar?';

  @override
  String get coachCorrect =>
      'Ajaýyp iş! Indikä geçeliň.\nSiz ony gördüňiz. Gowy oýnadyňyz!\nÖtgür göz. Arassa oýnadyňyz.\nÝene bir düwün dokaldy. Dowam ediň!';

  @override
  String get coachRetry =>
      'Öwreniň, soň özüňiz synanyşyň.\nIndi bilýärsiňiz. «Gaýtala» basyň!\nÇöpleriň bilelikde nähili işleýändigine syn ediň.';

  @override
  String get coachDaily =>
      'Mesele gününi hiç haçan geçirmäň!\nIlki küştleri, alyşlary we haýbatlary gözläň.\nGünde bir mesele erbet göçümleri daşlaşdyrýar.\nHowlukmaň: iň gowy göçüm adatça mejbur edýär.';

  @override
  String achEarnedOf(int earned, int total) {
    return '$earned/$total gazanyldy';
  }

  @override
  String get achUnlocked => 'Baýrak gazanyldy';

  @override
  String get achEarned => 'gazanyldy';

  @override
  String get achNotEarned => 'entek gazanylmady';

  @override
  String get ach_first_game_t => 'Ilkinji göçüm';

  @override
  String get ach_first_game_d => 'Bot bilen bir oýun gutaryň';

  @override
  String get ach_first_win_t => 'Ilkinji ýeňiş';

  @override
  String get ach_first_win_d => 'Bota garşy oýun ýeňiň';

  @override
  String get ach_checkmate_t => 'Şahmat!';

  @override
  String get ach_checkmate_d => 'Oýuny şahmat bilen ýeňiň';

  @override
  String get ach_quick_mate_t => 'Ýyldyrym';

  @override
  String get ach_quick_mate_d => 'Boty 20 ýa-da has az göçümde şahmat ediň';

  @override
  String get ach_giant_slayer_t => 'Äpet ýeňiji';

  @override
  String get ach_giant_slayer_d =>
      'Reýtingi siziňkiden 300 ýa-da has ýokary bota ýeňiň';

  @override
  String get ach_three_bots_t => 'Ýokary galýan ýyldyz';

  @override
  String get ach_three_bots_d => '3 dürli bota ýeňiň';

  @override
  String get ach_all_bots_t => 'Çempion';

  @override
  String get ach_all_bots_d => 'Ähli botlara ýeňiň';

  @override
  String get ach_marathon_t => 'Marafon';

  @override
  String get ach_marathon_d => '60 ýa-da has köp göçümli oýun oýnaň';

  @override
  String get ach_accurate_t => 'Ökde atyjy';

  @override
  String get ach_accurate_d => '90% takyklykly oýun oýnaň';

  @override
  String get ach_brilliant_t => 'Haýran galdyryjy!';

  @override
  String get ach_brilliant_d => 'Haýran galdyryjy göçüm ediň';

  @override
  String get ach_first_puzzle_t => 'Mesele çözüji';

  @override
  String get ach_first_puzzle_d => 'Ilkinji meseläňizi çözüň';

  @override
  String get ach_puzzles_25_t => 'Düwün-düwün';

  @override
  String get ach_puzzles_25_d => '25 mesele çözüň';

  @override
  String get ach_first_gol_t => 'Ilkinji göl';

  @override
  String get ach_first_gol_d => 'Bir göli doly dokaň';

  @override
  String get ach_whole_carpet_t => 'Ussat dokmaçy';

  @override
  String get ach_whole_carpet_d => 'Bäş göliň hemmesini dokaň';

  @override
  String get ach_streak_3_t => 'Üstünlik yzly-yzyna';

  @override
  String get ach_streak_3_d => 'Günüň meselesini yzly-yzyna 3 gün çözüň';

  @override
  String get ach_streak_7_t => 'Ody hepde';

  @override
  String get ach_streak_7_d => 'Günüň meselesini yzly-yzyna 7 gün çözüň';

  @override
  String get onbGetStarted => 'Başlaň';

  @override
  String get onbStartPlaying => 'Oýnamaga başlaň';

  @override
  String get onbSkip => 'Häzirlikçe geçiň';

  @override
  String get onbTitle => 'Gowulaşmaga kömek edýän küşt';

  @override
  String get onbHowStrong => 'Güýjüňiz nähili?';

  @override
  String get onbHowStrongSub =>
      'Bu başlangyç reýtingiňizi kesgitleýär. Ol oýnadygyňyzça üýtgeýär, şonuň üçin köp pikir etmäň.';

  @override
  String get lvlBeginner => 'Başlangyç';

  @override
  String get lvlBeginnerD => 'Men entek küşt öwrenip başladym.';

  @override
  String get lvlIntermediate => 'Orta';

  @override
  String get lvlIntermediateD =>
      'Men esaslary bilýärin we yzygiderli oýnaýaryn.';

  @override
  String get lvlAdvanced => 'Ösen';

  @override
  String get lvlAdvancedD =>
      'Men strategiýany we çylşyrymly ýagdaýlary düşünýärin.';

  @override
  String get lvlCompetitive => 'Ýaryşçy';

  @override
  String get lvlCompetitiveD =>
      'Men çynlakaý oýnaýaryn we ýaryşlara gatnaşyp bilerin.';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get yourAvatar => 'Siziň suratyňyz';

  @override
  String avatarOf(String name) {
    return '$name, siziň suratyňyz';
  }

  @override
  String get language => 'Dil';

  @override
  String get languageAuto => 'Ulgam';

  @override
  String get youWonGame => 'Siz ýeňdiňiz.';

  @override
  String get youWonOnTime => 'Siz wagt boýunça ýeňdiňiz.';

  @override
  String get botGreetBahar =>
      'Salam! Men Bahar. Men hem küşt öwrenýärin, oýnalyň!';

  @override
  String get botGreetElizabeth => 'Salam. Ýakymly bir oýun oýnalymy?';

  @override
  String get botGreetMark => 'Hey! Oýna taýynsyňyzmy? Men taýyn!';

  @override
  String get botGreetApex => 'Meni ýeňip bilersiňiz öýdýärsiňizmi? Görkeziň.';

  @override
  String get botGreetKarl => 'Howlukmaň. Küşt sabyrlylyga sylag berýär.';

  @override
  String get botGreetEnejan => 'Hoş geldiňiz! Oturyň, bir oýun oýnalyň.';

  @override
  String get botGreetMaya =>
      'Salam! Men akylly göçümleri halaýaryn. Siziňkini görkeziň.';

  @override
  String get botGreetYura => 'Oýnalyň. Men aňsat bermeýärin.';

  @override
  String get botGreetBerdi => 'Hoş geldiňiz. Küşt uzak ýol. Geliň, ýöreliň.';

  @override
  String get botCheerfulBlunder =>
      'Aha! Sag boluň!|Waý, muny bilgeşleýin etdiňizmi?';

  @override
  String get botCheerfulBrilliant =>
      'Waý, haýran galdyryjy göçüm!|Siz örän gowy oýnaýarsyňyz!';

  @override
  String get botCheerfulWin =>
      'Ýeňdim! Gowy oýun boldy!|Örän gyzykly boldy, ýene oýnalymy?';

  @override
  String get botCheerfulLoss =>
      'Siz ýeňdiňiz! Gutlaýaryn!|Waý, ýeňdiňiz! Ýene bir oýnalyň!';

  @override
  String get botCheerfulDraw =>
      'Deňe deň! Adalatly netije.|Hiç kim utulmady, ikimiz hem gazandyk!';

  @override
  String get botCalmBlunder => 'Gyzykly saýlaw.|Muny şatlyk bilen alaryn.';

  @override
  String get botCalmBrilliant =>
      'Gowy göçüm. Gözüňiz ýitidir.|Täsirli. Muny garaşmadym.';

  @override
  String get botCalmWin =>
      'Gowy oýun. Sag boluň.|Indiki gezek bagtyňyz getsin.';

  @override
  String get botCalmLoss =>
      'Gowy oýnadyňyz. Mynasyp ýeňiş.|Gutlaýaryn, hakyky ýeňiş.';

  @override
  String get botCalmDraw => 'Adalatly netije.|Güýçlerimiz deň eken.';

  @override
  String get botCockyBlunder => 'Ha! Aňsat boldy.|Bu siziň meýilnamaňyzmydy?';

  @override
  String get botCockyBrilliant =>
      'Bagt getirdi. Öwrenişmäň.|Ýagşy, bu erbet däl.';

  @override
  String get botCockyWin => 'Hiç şübhem ýokdy.|Indiki gezek, çempion.';

  @override
  String get botCockyLoss =>
      'Bolýar, bu gezek siz. Täzeden?|Täze başlaýanyň bagty. Ýene!';

  @override
  String get botCockyDraw =>
      'Deňe deň? Men entek gyzyp ýördüm.|Hm. Indiki gezek men ýeňerin.';

  @override
  String get botWiseBlunder => 'Göçmezden öň oýlanyň.|Her göçümiň bahasy bar.';

  @override
  String get botWiseBrilliant => 'Ýatda galjak göçüm.|Ine, hakyky küşt.';

  @override
  String get botWiseWin => 'Her oýun bir zat öwredýär.|Muňa seredip öwreniň.';

  @override
  String get botWiseLoss =>
      'Siz maňa bir zat öwretdiňiz.|Gowy oýnadyňyz, mynasyp ýeňiş.';

  @override
  String get botWiseDraw =>
      'Deňagramlylyk hem netijedir.|Rahat oýun, rahat tamamlanyş.';

  @override
  String get botChat => 'Botlaryň gepleşigi';

  @override
  String get botChatSub => 'Botlar oýun barada pikir aýdýar';

  @override
  String get reviewTitle => 'Oýunyň seljermesi';

  @override
  String get reviewButton => 'Seljerme';

  @override
  String get reviewAccuracy => 'Takyklyk';

  @override
  String get reviewMoves => 'Göçümler';

  @override
  String get reviewGraph => 'Kim öňdedi';

  @override
  String get reviewKeyTitle => 'Öwrenmeli göçümler';

  @override
  String get reviewNoBig => 'Uly ýalňyşlyk ýok. Gowy oýnadyňyz!';

  @override
  String reviewBestWas(String san) {
    return 'Takyk göçüm: $san';
  }

  @override
  String reviewMoveNo(int n) {
    return '$n-nji göçüm';
  }

  @override
  String get reviewOpenReplay => 'Gaýtalamany aç';

  @override
  String get reviewNoEngine =>
      'Bu enjamda hereketlendiriji ýok, oýny seljerip bolmaýar.';

  @override
  String get reviewFailed => 'Seljerme tamamlanmady.';

  @override
  String get reviewTooShort => 'Bu oýun seljermek üçin gaty gysga.';

  @override
  String get navLearn => 'Sapaklar';

  @override
  String get learnTitle => 'Sapaklar';

  @override
  String get learnSub => 'Ilkinji göçümden şahmada çenli';

  @override
  String get lessonStart => 'Sapagy başla';

  @override
  String get learnWrong => 'Bolmady. Ýene synanyşyň.';

  @override
  String get learnStalemate => 'Bu pat, deňe deň. Şahmady tapyň.';

  @override
  String get learnWellDone => 'Ajaýyp!';

  @override
  String get lessonDone => 'Sapak tamamlandy!';

  @override
  String get lessonNext => 'Indiki sapak';

  @override
  String get lessonPlayGame => 'Oýun oýnaň';

  @override
  String get learnHint => 'Kömek';

  @override
  String get learnAllDone => 'Ähli sapaklary gutardyňyz. Oýnamaga wagt!';

  @override
  String get pieceKing => 'Şa';

  @override
  String get piecePawn => 'Peşka';

  @override
  String taskCollectOne(String piece) {
    return '$piece bilen ýyldyza baryň';
  }

  @override
  String taskCollectMany(String piece) {
    return '$piece bilen ähli ýyldyzlary ýygnaň';
  }

  @override
  String get taskCapture => 'Bellenen ähli çöpleri alyň';

  @override
  String get taskBestCapture => 'Iň gymmat çöpi alyň';

  @override
  String get taskCheck => 'Küşt beriň';

  @override
  String get taskMate => 'Bir göçümde şahmat ediň';

  @override
  String get taskEscape => 'Şaňyza küşt berildi. Ondan çykyň.';

  @override
  String get taskEscapeCapture => 'Hüjüm edýän çöpi alyp, küştden çykyň';

  @override
  String get taskCastleKing =>
      'Kiçi rokirowka ediň: şany gala tarap iki öýjük süýşüriň';

  @override
  String get taskCastleQueen =>
      'Uly rokirowka ediň: şany gala tarap iki öýjük süýşüriň';

  @override
  String get taskEnPassant => 'Peşkany geçip barýarka alyň (en passant)';

  @override
  String get taskPromote => 'Peşkany soňky hatara ýetirip, ýokarlandyryň';

  @override
  String get lessonPawnTitle => 'Peşka';

  @override
  String get lessonPawnIntro =>
      'Peşkalar piýada esgerlerdir. Peşka bir öýjük öňe, başlangyç ýerinden bolsa iki öýjük öňe göçýär. Ol diňe çapraz bir öýjügi alýar, göni öňdäkini däl.';

  @override
  String get lessonRookTitle => 'Gala';

  @override
  String get lessonRookIntro =>
      'Gala göni çyzykda, hatar ýa-da sütün boýunça islendik öýjük sanyna göçýär. Ol başga çöpleriň üstünden böküp bilmeýär.';

  @override
  String get lessonBishopTitle => 'Pil';

  @override
  String get lessonBishopIntro =>
      'Pil çapraz islendik öýjük sanyna göçýär. Ol hemişe şol bir reňkdäki öýjüklerde galýar.';

  @override
  String get lessonQueenTitle => 'Wezir';

  @override
  String get lessonQueenIntro =>
      'Wezir iň güýçli çöp. Ol gala bilen pilin göçümlerini birleşdirýär: göni ýa-da çapraz islendik öýjük sanyna.';

  @override
  String get lessonKnightTitle => 'At';

  @override
  String get lessonKnightIntro =>
      'At «G» şekilinde göçýär: bir tarapa iki öýjük, ýanyna bir öýjük. Ol başga çöpleriň üstünden böküp bilýän ýeke-täk çöpdür.';

  @override
  String get lessonKingTitle => 'Şa';

  @override
  String get lessonKingIntro =>
      'Şa islendik tarapa bir öýjük göçýär. Ony goraň: şa ýitse, oýun ýitýär. Ol garşydaşyň şasynyň ýanyna ýa-da hüjüm astyndaky öýjüge baryp bilmeýär.';

  @override
  String get lessonValuesTitle => 'Daşlary almak';

  @override
  String get lessonValuesIntro =>
      'Çöpleriň bahasy bar: peşka 1, at 3, pil 3, gala 5, wezir 9. Has gymmat çöpi almak artykmaçlyk berýär. Hemişe iň gymmat çöpi almagy gözläň.';

  @override
  String get lessonCheckTitle => 'Küşt';

  @override
  String get lessonCheckIntro =>
      'Şa hüjüm astynda bolsa, oňa küşt diýilýär. Derrew küştden çykmaly: şany süýşüriň, hüjümi ýapyň ýa-da hüjüm edýän çöpi alyň.';

  @override
  String get lessonSpecialTitle => 'Aýratyn göçümler';

  @override
  String get lessonSpecialIntro =>
      'Rokirowka şany gala tarap iki öýjük süýşürýär, gala bolsa onuň üstünden geçýär. En passant peşka iki öýjük bilen geçen garşydaş peşkany almaga mümkinçilik berýär. Soňky hatara ýeten peşka ýokarlanýar, adatça wezir bolýar.';

  @override
  String get lessonMateTitle => 'Şahmat';

  @override
  String get lessonMateIntro =>
      'Şahmat – çykyp bolmaýan küşt: oýun gutarýar we siz ýeňýärsiňiz. Garşydaşyň göçümi ýok, ýöne küşt ýok bolsa, bu pat – deňe deň. Ýeňip barýarkaňyz, pat etmekden gaça duruň.';

  @override
  String get lessonFirstMatesTitle => 'Ilkinji şahmatlaryňyz';

  @override
  String get lessonFirstMatesIntro =>
      'Oýunlary ýeňdirýän üç nagyş: soňky hatardaky şahmat, iki galanyň basgançagy we wezir bilen şa. Bir göçümde şahmady tapyň.';

  @override
  String get campPiecesTitle => 'Çöpler';

  @override
  String get campPiecesSub => 'Her çöp nähili göçýär';

  @override
  String get campRulesTitle => 'Düzgünler';

  @override
  String get campRulesSub => 'Almak, küşt we aýratyn göçümler';

  @override
  String get campMateTitle => 'Şahmat';

  @override
  String get campMateSub => 'Ilkinji oýunlaryňyzy ýeňiň';

  @override
  String campLabel(int n) {
    return '$n-NJI LAGER';
  }

  @override
  String get summitLabel => 'DEPE';

  @override
  String learnUpNext(int n) {
    return 'INDIKI · $n-NJI SAPAK';
  }

  @override
  String lessonLabel(int n) {
    return '$n-NJI SAPAK';
  }

  @override
  String lessonMinutes(int n, int m) {
    return '$n tabşyryk · $m min';
  }

  @override
  String get learnSummitDone => 'Siz depä çykdyňyz';

  @override
  String get lessonMistakes => 'Ýalňyşlyklar';

  @override
  String get lessonHintsUsed => 'Kömekler';

  @override
  String get lessonTasksDone => 'Tabşyryklar';

  @override
  String get lessonBackToMap => 'Sapaklara dolan';

  @override
  String get learnCoachDone => 'Boldy!';

  @override
  String get lessonPerfect => 'Kemsiz sapak!';

  @override
  String get onbStartLesson => 'Ilkinji sapagy başla';

  @override
  String lessonLocked(int n) {
    return 'Ilki $n-nji sapagy tamamlaň.';
  }

  @override
  String get lessonLockedHint => 'Her sapak öňküsine daýanýar.';

  @override
  String lessonLockedOpen(int n) {
    return '$n-nji sapagy aç';
  }

  @override
  String get yourName => 'Adyňyz';

  @override
  String get defaultPlayerName => 'Oýunçy';

  @override
  String get saveName => 'Ýatda sakla';

  @override
  String get continueGame => 'Oýny dowam et';

  @override
  String continueGameSub(String who, int n) {
    return '$who · $n-nji göçüm';
  }

  @override
  String get retryTitle => 'Näme göçmelidiňiz?';

  @override
  String get retryRight => 'Dogry göçüm!';

  @override
  String get retryWrong => 'Doly däl. Ýene synanyşyň.';

  @override
  String get retryShow => 'Jogaby görkez';

  @override
  String get retryTry => 'Täzeden synanyş';

  @override
  String get retryNoPosition => 'Bu göçümi görkezip bolmaýar.';

  @override
  String get reviewAnalyzingTitle => 'Oýnuňyz seljerilýär';

  @override
  String reviewCheckingMove(int n, int total) {
    return '$total göçümiň $n-njisi barlanýar';
  }

  @override
  String get reviewTip1 =>
      'Takyklyk her göçümiňizi motoryň iň gowy göçümi bilen deňeşdirýär.';

  @override
  String get reviewTip2 =>
      'Uly ýalňyşlyk bir göçümde köp zat ýitirýär. Ilki şolary gözläň.';

  @override
  String get reviewTip3 =>
      'Esasy pursatdaky gaýtalama düwmesine basyp, şol ýagdaýy täzeden synanyşyň.';

  @override
  String get reviewTip4 =>
      'Ajaýyp göçümler seýrek bolýar: motoryň razy bolan gurbany.';

  @override
  String get reviewTip5 => 'Seljerilen oýun indiki gezek derrew açylýar.';

  @override
  String get sendErrorReport => 'Ýalňyşlyk hasabatyny iber';

  @override
  String get taskFork => 'Wilka: bir göçümde iki çöpe hüjüm ediň';

  @override
  String get taskPin => 'Çöpi öz şasyna baglaň';

  @override
  String get taskSkewer => 'Şaha küşt beriň we arkasyndaky çöpi utuň';

  @override
  String get lessonForkTitle => 'Wilka';

  @override
  String get lessonForkIntro =>
      'Wilka bir wagtda iki çöpe hüjüm edýär. Garşydaş diňe birini halas edip bilýär, beýlekisini siz alýarsyňyz. Atlar wilkanyň ussatlary.';

  @override
  String get lessonPinTitle => 'Baglama';

  @override
  String get lessonPinIntro =>
      'Baglanan çöp ýöräp bilmeýär, sebäbi arkasyndaky şa küşt astynda galar. Çöpi baglaň, soň ony utmak üçin oňa ýene hüjüm ediň.';

  @override
  String get lessonSkewerTitle => 'Şiş';

  @override
  String get lessonSkewerIntro =>
      'Şiş tersine baglama: şaha küşt berýärsiňiz, ol çetleşmeli bolýar, siz bolsa arkasyndaky çöpi alýarsyňyz.';

  @override
  String get lessonPatternsTitle => 'Şahmat nagyşlary';

  @override
  String get lessonPatternsIntro =>
      'Güýçli oýunçylar şahmatlary görnüşinden tanaýar: at bilen gysylan şahmat, şanyň ýanyndaky wezir, bilelikde işleýän gala we at. Bir göçümde şahmady tapyň.';

  @override
  String get campTacticsTitle => 'Taktika';

  @override
  String get campTacticsSub => 'Akylly göçümler bilen çöp utuň';

  @override
  String get profile => 'Profil';

  @override
  String get username => 'Ulanyjy ady';

  @override
  String get usernameRule => '3–20 latyn harpy, san ýa-da _';

  @override
  String get bio => 'Özüňiz barada';

  @override
  String get choosePhoto => 'Surat saýla';

  @override
  String get removePhoto => 'Suraty aýyr';

  @override
  String get onbNameTitle => 'Size näme diýeli?';

  @override
  String get onbNameSub => 'Muny soňra profiliňizde üýtgedip bilersiňiz.';

  @override
  String get editProfile => 'Profili üýtget';

  @override
  String get navTrain => 'Türgenleşik';

  @override
  String get joined => 'Goşulan senesi';

  @override
  String get rating => 'Reýting';

  @override
  String get games => 'Oýunlar';

  @override
  String get gameHistory => 'Oýunlarym';

  @override
  String playerGamesTitle(String name) {
    return '$name oýunlary';
  }

  @override
  String get viewAll => 'Hemmesi';

  @override
  String get qrCode => 'QR kod';

  @override
  String get trainSoonSub =>
      'Türgenleşmegiň täze usuly ýakyn wagtda geler. Oňa çenli meseleler bilen taýýarlygyňyzy saklaň.';

  @override
  String get solvePuzzles => 'Mesele çözüň';

  @override
  String get logOut => 'Çyk';

  @override
  String get logOutTitle => 'Ulgamdan çykmalymy?';

  @override
  String get logOutSub =>
      'Adyňyz, ulanyjy adyňyz, özüňiz barada we suratyňyz bu enjamdan aýrylar, siz myhman hökmünde oýnarsyňyz. Oýunlaryňyz we ösüşiňiz galar.';

  @override
  String get youWonTitle => 'Siz ýeňdiňiz!';

  @override
  String get youLostTitle => 'Siz utuldyňyz';

  @override
  String get byCheckmate => 'şahmat bilen';

  @override
  String get byResignation => 'boýun alyş bilen';

  @override
  String get byTimeout => 'wagt boýunça';

  @override
  String get byStalemate => 'pat bilen';

  @override
  String get byRepetition => 'gaýtalanma bilen';

  @override
  String get byFiftyMove => '50 göçüm düzgüni boýunça';

  @override
  String get byInsufficient => 'çöp ýetmezçiligi sebäpli';

  @override
  String get byAgreement => 'ylalaşyk bilen';

  @override
  String get byTimeNoMate => 'wagt boýunça, şahmat mümkin däl';

  @override
  String get tierCommon => 'Adaty';

  @override
  String get tierRare => 'Seýrek';

  @override
  String get tierMythic => 'Mifiki';

  @override
  String get opItalianD =>
      'Çalt ösüş we merkez üçin ir göreş: c4-däki pil f7-ä seredýär, soňra c3 we d3 ýa-da d4. Daşyndan asuda, içi duzaklardan doly.';

  @override
  String get opRuyLopezD =>
      'Pil e5-i goraýan ata basyş edýär. Ýuwaş we baý meýilnama, bir asyrdan gowrak ýokary derejede esasy ýol.';

  @override
  String get opLondonD =>
      'Her oýunda diýen ýaly şol bir ýönekeý gurluş: d4, Pf4, e3, Af3 we c3. Ygtybarly, öwrenmesi aňsat we şa hüjüm etmäge köp mümkinçilik.';

  @override
  String get opQueensGambitD =>
      'Ak gara d-peşkasyny merkezden aýyrmak üçin c-peşkasyny hödürleýär. Gara alsa, ak uly merkez gurup, peşkany yzyna alýar.';

  @override
  String get opKingsGambitD =>
      'Ak f-liniýany açmak we hüjüme atylmak üçin ikinji göçümde f-peşkasyny berýär. Wagşy, töwekgel, romantik döwrüň söýgülisi.';

  @override
  String get opFriedLiverD =>
      'Iki at goragyna garşy at g5-e böküp, soňra f7-de özüni gurban edýär we gara şany açyk ýere çykarýar.';

  @override
  String get opSicilianD =>
      'Gara 1.e4-e c5 bilen jogap berýär we deň bolmadyk göreşe girýär: gara deňe-deňlik üçin däl, ýeňiş üçin oýnaýar.';

  @override
  String get opFrenchD =>
      'Gara e6 we d5 bilen berk zynjyr gurýar, aga giňişlik berýär, soňra c5 bilen merkeze urýar.';

  @override
  String get opCaroKannD =>
      'Fransuz goragy ýaly, ýöne ak meýdançaly pil öň çykýar. Ygtybarly, böwsmesi kyn gorag we arassa peşka gurluşy.';

  @override
  String get opKingsIndianD =>
      'Gara bütin merkezi aga berýär, rokirowka edýär, soňra e5 ýa-da c5 bilen urýar we köplenç şa ganatynda hüjüm edýär.';

  @override
  String get opScandinavianD =>
      'Gara d5 bilen derrew e4-e hüjüm edýär. Bir ýönekeý pikir, çalt oýun we az nazaryýet.';

  @override
  String get opBudapestD =>
      '1.d4 Af6 2.c4-e garşy gara çöpleri çalt boşatmak üçin e5 oýnaýar. Peşka köplenç yzyna gelýär, başlangyç bolsa galýar.';

  @override
  String get kindOpening => 'Debýut';

  @override
  String get kindDefense => 'Gorag';

  @override
  String get kindGambit => 'Gambit';

  @override
  String get kindAttack => 'Hüjüm';

  @override
  String get trainAll => 'Hemmesi';

  @override
  String get trainSearch => 'Debýut gözläň';

  @override
  String get trainTryFirst => 'Birinji warianty synap görüň';

  @override
  String get trainTry => 'Synap gör';

  @override
  String trainLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wariant',
    );
    return '$_temp0';
  }

  @override
  String get trainAsWhite => 'Ak bilen';

  @override
  String get trainAsBlack => 'Gara bilen';

  @override
  String trainPractise(String name) {
    return '$name bilen oýnaň';
  }

  @override
  String get trainNoResults => 'Hiç zat tapylmady.';

  @override
  String get trainMainLine => 'Esasy wariant';

  @override
  String get trainSecondLine => 'Ikinji wariant';

  @override
  String get trainThirdLine => 'Üçünji wariant';

  @override
  String trainOrigin(String origin) {
    return 'Ady: $origin';
  }

  @override
  String get toStart => 'Başyna';

  @override
  String get toEnd => 'Soňuna';

  @override
  String trainLineProgress(String name, int done, int total) {
    return '$name · $done/$total göçüm';
  }

  @override
  String trainLineWrong(String san) {
    return 'Wariant boýunça däl. $san oýnaň';
  }

  @override
  String get trainLineDone => 'Wariant tamam! Indi dowam ediň.';

  @override
  String get showBestAfterLine =>
      'Debýut wariantyny tamamlanyňyzdan soň açylar';

  @override
  String get yourMove => 'Siziň gezegiňiz';

  @override
  String sideToMove(String name) {
    return 'Gezek: $name';
  }

  @override
  String get continueButton => 'Dowam et';

  @override
  String get discardGame => 'Bu oýny aýyr';

  @override
  String get gameRemoved => 'Oýun aýryldy';

  @override
  String get undo => 'Yzyna gaýtar';

  @override
  String get doneButton => 'Taýýar';

  @override
  String lessonNumber(int n) {
    return 'Sapak $n';
  }

  @override
  String get opViennaD =>
      'Ak ilki bilen wezir atyny çykarýar we f4-i ätiýaçda saklaýar: asuda başlangyç, at eýýäm oýunda bolan şa gambitine öwrülip biler.';

  @override
  String get opPircD =>
      'Gara aga uly merkez gurmaga ýol berýär, pili g7-e goýýar we soňra merkeze urýar. Çeýe we garşy hüjüme baý.';

  @override
  String get opDutchD =>
      'Gara 1.d4-e f5 bilen jogap berýär, e4-i eýeleýär we şa ganatyna nyşana alýar. Ilkinji göçümden deň däl oýun, göreşmek isleýänler üçin.';

  @override
  String get opNimzoD =>
      'Gara c3-däki aty pil bilen baglaýar we e4 üçin peşkalar bilen däl-de, çöpler bilen göreşýär. 1.d4-e iň abraýly jogaplaryň biri.';

  @override
  String get country => 'Ýurt';

  @override
  String get countryNone => 'Görkezilmedi';

  @override
  String get searchCountries => 'Ýurt gözläň';

  @override
  String get offlineBanner => 'Siz onlaýn däl';

  @override
  String get onlineReconnecting => 'Täzeden birikdirilýär…';

  @override
  String get onlineConnection => 'Baglanyşyk';

  @override
  String get backOnlineBanner => 'Ýene onlaýn';

  @override
  String get playersTitle => 'Oýunçylar';

  @override
  String get playersSearch => 'Oýunçy gözle';

  @override
  String get playersEmpty => 'Oýunçy tapylmady';

  @override
  String get playersLoadFailed => 'Oýunçylary ýükläp bolmady';

  @override
  String get playersSaved => 'Saklanan sanaw görkezilýär';

  @override
  String get allPlayers => 'Ähli oýunçylar';

  @override
  String get signIn => 'Giriş';

  @override
  String get createAccount => 'Hasap aç';

  @override
  String get haveAccount => 'Hasabym bar';

  @override
  String get emailLabel => 'E-poçta';

  @override
  String get emailOrUsername => 'E-poçta ýa-da ulanyjy ady';

  @override
  String get passwordLabel => 'Parol';

  @override
  String get confirmPassword => 'Paroly tassykla';

  @override
  String get signOut => 'Çyk';

  @override
  String get usernameTaken => 'Bu ulanyjy ady eýýäm alnan';

  @override
  String get usernameFree => 'Ulanyjy ady boş';

  @override
  String get usernameReserved => 'Bu ulanyjy ady elýeterli däl';

  @override
  String get invalidEmail => 'Dogry e-poçta giriziň';

  @override
  String get passwordShort => 'Iň az 8 nyşan';

  @override
  String get passwordsDiffer => 'Parollar gabat gelmeýär';

  @override
  String get invalidCredentials => 'E-poçta, ulanyjy ady ýa-da parol nädogry';

  @override
  String get emailTaken => 'Bu e-poçta bilen hasap eýýäm bar';

  @override
  String get noInternet => 'Internet ýok. Birleşenden soň täzeden synanyşyň.';

  @override
  String get genericError => 'Bir zat nädogry gitdi. Täzeden synanyşyň.';

  @override
  String get rateLimited => 'Köp synanyşyk, biraz garaşyň';

  @override
  String get verifyTitle => 'E-poçtaňyzy tassyklaň';

  @override
  String verifySubtitle(String email) {
    return '$email salgysyna 6 sanly kod iberdik';
  }

  @override
  String get verifyCode => 'Kod';

  @override
  String get verifyButton => 'Tassykla';

  @override
  String get resendCode => 'Täze kod iber';

  @override
  String resendIn(int seconds) {
    return 'Täze kod $seconds s soň';
  }

  @override
  String get codeWrong => 'Kod gabat gelmedi';

  @override
  String get codeExpired => 'Koduň möhleti gutardy, täzesini iberiň';

  @override
  String get codeTooMany => 'Köp ýalňyş synanyşyk, täze kod iberiň';

  @override
  String get codeSent => 'Kod iberildi';

  @override
  String get signInToSeePlayers => 'Beýleki oýunçylary görmek üçin giriň';

  @override
  String get signInToSeePlayersBody =>
      'Oýunçylar diňe girenlere görünýär. Oýunlaryňyz we öňegidişligiňiz telefonyňyzda galýar.';

  @override
  String accountSignedInAs(String email) {
    return '$email hökmünde girdiňiz';
  }

  @override
  String onbStepOf(int step, int total) {
    return '$total ädimden $step-nji';
  }

  @override
  String get onbPreview => 'Beýleki oýunçylar sizi şeýle görer';

  @override
  String get accountCardTitle => 'Mugt hasap açyň';

  @override
  String get accountCardBody =>
      'Kimiň onlaýndygyny görüň, oýunçy tapyň we profiliňizi islendik telefonda saklaň.';

  @override
  String get authWelcomeBack => 'Hoş geldiňiz';

  @override
  String get authSignInSub => 'Küşt ýolyňyzy dowam etmek üçin giriň.';

  @override
  String get authCreateTitle => 'Hasabyňyzy açyň';

  @override
  String get authCreateSub =>
      'Öňegidişligiňizi saklaň we hakyky adamlar bilen oýnaň.';

  @override
  String get authNoAccount => 'Hasabyňyz ýokmy?';

  @override
  String get authHaveAccount => 'Hasabyňyz barmy?';

  @override
  String get authPasswordTitle => 'Parol saýlaň';

  @override
  String get authPasswordSub => 'Onuň bilen hasabyňyza girersiňiz.';

  @override
  String get passwordWeak => 'Parol gaty ýönekeý';

  @override
  String get pwRuleLength => 'Iň az 8 nyşan';

  @override
  String get pwRuleUpper => 'Bir baş harp';

  @override
  String get pwRuleLower => 'Bir kiçi harp';

  @override
  String get pwRuleDigit => 'Bir sifr';

  @override
  String get pwRuleNoName => 'Ulanyjy adyňyz ýa-da e-poçtaňyz bolmasyn';

  @override
  String get showPassword => 'Paroly görkez';

  @override
  String get hidePassword => 'Paroly gizle';

  @override
  String get learnFirstTitle => 'Ilki göçümleri öwreniň';

  @override
  String get learnFirstBody =>
      'Siz «Başlangyç» derejesini saýladyňyz. Çöpleriň nähili ýöreýändigi barada 6 sapagy tamamlaň, şonda Küştüň galan ähli bölümleri açylar. Takmynan 10 minut alar.';

  @override
  String learnFirstProgress(int done) {
    return '6 sapakdan $done tamamlandy';
  }

  @override
  String get learnFirstKeep => 'Öwrenmegi dowam et';

  @override
  String get learnFirstSkip => 'Çöpleriň nähili ýöreýändigini bilýärin';

  @override
  String get friendAdd => 'Dost goş';

  @override
  String get friendRequested => 'Haýyş iberildi';

  @override
  String get friendAccept => 'Kabul et';

  @override
  String get friendDecline => 'Ret et';

  @override
  String get friendFriends => 'Dostlar';

  @override
  String get friendsSearch => 'Dost gözle';

  @override
  String friendRemoveTitle(String name) {
    return '$name dostlaryňyzdan aýrylsynmy?';
  }

  @override
  String get friendRemove => 'Aýyr';

  @override
  String get friendCancel => 'Haýyşy ýatyr';

  @override
  String get messageButton => 'Hat ýaz';

  @override
  String get messagesSoon => 'Hatlaşmak ýakyn wagtda goşular';

  @override
  String get friendRequests => 'Dostluk haýyşlary';

  @override
  String get friendsSection => 'Dostlaryňyz';

  @override
  String get everyonePlayers => 'Ähli oýunçylar';

  @override
  String get wantsToBeFriend => 'Siz bilen dost bolmak isleýär';

  @override
  String get playerMissing => 'Bu oýunçy tapylmady';

  @override
  String get photoNotUploaded =>
      'Suraty ýükläp bolmady. Soňrak täzeden synanyşyň.';

  @override
  String get notifications => 'Habarnamalar';

  @override
  String get notifEmpty =>
      'Häzirlikçe täze zat ýok. Dostluk haýyşlary şu ýerde görüner.';

  @override
  String get notifClearAll => 'Hemmesini arassala';

  @override
  String get flipBoard => 'Tagtany öwür';

  @override
  String get flipShort => 'Öwür';

  @override
  String get flipBoardSub => 'Tagta beýleki tarapdan serediň';

  @override
  String get friendSent => 'Iberildi';

  @override
  String get noFriendsYet =>
      'Häzirlikçe dost ýok. Oýunçylary ýer şary nyşany arkaly tapyň.';

  @override
  String get chatsTitle => 'Hatlar';

  @override
  String get chatsEmpty =>
      'Häzirlikçe hat ýok. Dostuňyzyň profilini açyp, «Hat ýaz» basyň.';

  @override
  String chatSayHi(String name) {
    return '$name bilen salamlaşyň 👋';
  }

  @override
  String get chatHint => 'Hat';

  @override
  String chatReplyingTo(String name) {
    return '$name jogap';
  }

  @override
  String get chatYou => 'Siz';

  @override
  String get chatOnline => 'onlaýn';

  @override
  String get chatToday => 'Şu gün';

  @override
  String get chatYesterday => 'Düýn';

  @override
  String get chatCopy => 'Göçür';

  @override
  String get chatReply => 'Jogap ber';

  @override
  String get chatCopied => 'Göçürildi';

  @override
  String get chatFriendsOnly =>
      'Diňe dostlaryňyza hat ýazyp bilersiňiz. Ilki dost goşuň.';

  @override
  String get chatNotSent => 'Iberilmedi. Gaýtadan synanyşmak üçin basyň.';

  @override
  String get chatSend => 'Iber';

  @override
  String chatTextedYou(String name) {
    return '$name size hat ýazdy';
  }

  @override
  String get chatBeKind =>
      'Hatlaryňyzda mähirli we hormatly boluň. Gödek sözler we kemsitmeler bolmasyn.';

  @override
  String get challengeButton => 'Çagyr';

  @override
  String get challengeSoon => 'Oýna çagyrmak ýakyn wagtda goşular';

  @override
  String get chatEdit => 'Üýtget';

  @override
  String get chatEditing => 'Üýtgedilýär';

  @override
  String get chatDelete => 'Poz';

  @override
  String get chatDeleteTitle => 'Hat pozulsynmy?';

  @override
  String get chatDeleteEveryone => 'Hemmeler üçin poz';

  @override
  String get chatDeleteMe => 'Diňe menden poz';

  @override
  String get chatEdited => 'üýtgedildi';

  @override
  String get chatEditTooLate => 'Haty diňe bir günüň dowamynda üýtgedip bolýar';

  @override
  String get chatRead => 'Okaldy';

  @override
  String get chatSentState => 'Iberildi';

  @override
  String challengeTitle(String name) {
    return '$name oýna çagyr';
  }

  @override
  String get challengeSend => 'Çagyryş iber';

  @override
  String onlineWaiting(String name) {
    return '$name kabul etmegine garaşylýar…';
  }

  @override
  String get onlineCancel => 'Çagyryşy ýatyr';

  @override
  String onlineInvite(String name) {
    return '$name sizi oýna çagyrýar';
  }

  @override
  String onlineYouPlay(String side, String clock) {
    return 'Siz $side oýnaýarsyňyz · $clock';
  }

  @override
  String get onlineYourMove => 'Siziň gezegiňiz';

  @override
  String onlineTheirMove(String name) {
    return '$name gezegi';
  }

  @override
  String get onlineDraw => 'Deňe deň';

  @override
  String onlineDeclined(String name) {
    return '$name çagyryşy ret etdi';
  }

  @override
  String get onlineCancelled => 'Çagyryş ýatyryldy';

  @override
  String get challengesSection => 'Çagyryşlar';

  @override
  String get onlineGamesSection => 'Oýunlaryňyz';

  @override
  String onlinePlaying(String name) {
    return '$name bilen oýun';
  }

  @override
  String get onlineOpen => 'Aç';

  @override
  String get onlineNotLegal => 'Bu göçüm bolmaýar';

  @override
  String get onlineFriendsOnly => 'Diňe dostlaryňyzy çagyryp bilersiňiz';

  @override
  String get onlineOfferDraw => 'Deňe deň teklip edilsinmi?';

  @override
  String onlineOfferDrawSub(String name) {
    return '$name kabul edip ýa-da ret edip biler.';
  }

  @override
  String onlineDrawOffered(String name) {
    return '$name deňe deň teklip edýär';
  }

  @override
  String onlineLatency(int ms) {
    return 'Ping: $ms ms';
  }

  @override
  String get onbGoalTitle => 'Günde näçe mesele?';

  @override
  String get onbGoalSub =>
      'Günlük maksat saýlaň. Her gün azdan, hepdede bir köpden gowy.';

  @override
  String get goalCasual => 'Ýeňil';

  @override
  String get goalRegular => 'Adaty';

  @override
  String get goalSerious => 'Çynlakaý';

  @override
  String get goalIntense => 'Güýçli';

  @override
  String get puzzleGoal => 'Mesele maksady';

  @override
  String get puzzleGoalToday => 'Şu gün';

  @override
  String get puzzleGoalDone => 'Şu günlük boldy!';

  @override
  String puzzleGoalProgress(int done, int goal) {
    return 'Mesele maksady: $done/$goal';
  }

  @override
  String onlineDrawDeclined(String name) {
    return '$name deňe deňi ret etdi';
  }

  @override
  String get friendsNow => 'Indi siz dost';

  @override
  String get analysisTitle => 'Derňew';

  @override
  String get analysisBoard => 'Derňew tagtasy';

  @override
  String get analysisOpen => 'Derňewde aç';

  @override
  String get engineLines => 'Kompýuteriň setirleri';

  @override
  String get engineLinesSub => 'Kompýuteriň iň gowy göçümleri we bahasy';

  @override
  String get engineButton => 'Kompýuter';

  @override
  String engineDepth(int n) {
    return 'Çuňluk $n';
  }

  @override
  String get engineOff => 'Kompýuter öçük';

  @override
  String get linesCount => 'Setirler';

  @override
  String get bestArrow => 'Teklip oklary';

  @override
  String get threatArrow => 'Howp oklary';

  @override
  String get threatArrowSub => 'Garşydaşyň howpy';

  @override
  String get newAnalysis => 'Täze derňew';

  @override
  String get pastePgnFen => 'PGN ýa-da FEN goý';

  @override
  String get pasteFailed => 'Buferde PGN ýa-da FEN ýok';

  @override
  String get promoteLine => 'Esasy setir et';

  @override
  String get deleteFromHere => 'Şu ýerden poz';

  @override
  String get startingPosition => 'Başlangyç ýagdaý';

  @override
  String get moreActions => 'Goşmaça';

  @override
  String get importGames => 'Oýunlary getir';

  @override
  String get importHint =>
      'chess.com ýa-da lichess-däki soňky oýunlaryňyz, Küşt-de seljermek üçin.';

  @override
  String get importFind => 'Oýunlary tap';

  @override
  String importNotFound(String name) {
    return '$name atly oýunçy ýok';
  }

  @override
  String get importNoGames => 'Entek adaty oýun ýok';
}
