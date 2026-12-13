// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Rhythmix Golf';

  @override
  String get modeGrand => '🏌️ Voller Schwung';

  @override
  String get modeGrandSub => 'Tempo 3 : 1';

  @override
  String get modePutt => '⛳ Putten';

  @override
  String get modePuttSub => 'Tempo 2 : 1';

  @override
  String get markerStart => 'Start';

  @override
  String get markerTop => 'Top';

  @override
  String get markerImpact => 'Treffpunkt';

  @override
  String metroTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'Metronom · voller Schwung 3:1',
        'other': 'Metronom · Putten 2:1',
      },
    );
    return '$_temp0';
  }

  @override
  String get fieldUp => 'Rückschwung (Sekunden)';

  @override
  String get fieldDown => 'Abschwung (Sekunden)';

  @override
  String get keepRatio => 'Verhältnis beibehalten, wenn ich einen Wert ändere';

  @override
  String swingSpeed(int percent) {
    return 'Schwunggeschwindigkeit: $percent %';
  }

  @override
  String get resetDefaults => 'Standardwerte';

  @override
  String metroSummary(String up, String down, String ratio, String total) {
    return 'Rückschwung $up s · Abschwung $down s · Verhältnis $ratio:1 · Schwung $total s';
  }

  @override
  String pauseBetween(String seconds) {
    return 'Pause zwischen zwei Schwüngen: $seconds s';
  }

  @override
  String get metroStart => 'Starten';

  @override
  String get metroStop => 'Stopp';

  @override
  String get metroHelp =>
      'Drei Töne pro Schwung: Start (tief), Top des Rückschwungs (mittel), Treffpunkt (hoch). Der Ton läuft auch bei gesperrtem Bildschirm und im Stumm-Modus weiter.';

  @override
  String analyzeTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'Vollen Schwung analysieren',
        'other': 'Putt analysieren',
      },
    );
    return '$_temp0';
  }

  @override
  String get filmTip =>
      '📱 Filme dich von vorn (mit Blick zur Kamera), mit ruhig gehaltenem Handy, ganzem Körper im Bild und eingeschaltetem Ton: Das Geräusch des Balls dient dazu, den Treffpunkt zu finden. Für mehr Genauigkeit nimm mit der Kamera-App in 60 Bildern/s auf und wähle dann das Video aus.';

  @override
  String get btnFilm => 'Filmen';

  @override
  String get btnPick => 'Video auswählen';

  @override
  String get videoIntro =>
      'Filme oder wähle ein Video: Die App liest die Bildrate, analysiert jedes Bild und setzt die drei Markierungen selbst.';

  @override
  String get videoCheck =>
      'Prüfe jede Markierung: Verschiebe den Bildstreifen, um das richtige Bild zu finden.';

  @override
  String get stripHelp =>
      'Verschiebe den Bildstreifen wie in einem Videoschnittprogramm. Tippe auf Start, Top oder Treffpunkt, um die Markierung auszuwählen: Beim Verschieben folgt sie dem Bild unter der weißen Linie. Tippe erneut auf dieselbe Taste, um die Auswahl aufzuheben.';

  @override
  String frameLabel(int index, int last, String time) {
    return 'Bild $index / $last · $time s';
  }

  @override
  String videoInfo(int width, int height, String fps, String seconds) {
    return 'Video: $width × $height · $fps Bilder/s · $seconds s';
  }

  @override
  String get statusLoading => 'Wird geladen…';

  @override
  String statusAnalyzing(int percent, int done, int total, int seconds) {
    return 'Analyse läuft… $percent % (Bild $done / $total, $seconds s)';
  }

  @override
  String hintFps(String fps) {
    return 'Aus der Datei gelesene Bildrate: $fps Bilder/s.';
  }

  @override
  String get hintPutt =>
      'Erkennung abgeschlossen (Putt: Markierungen anhand der Bewegung gefunden, ohne Ton).';

  @override
  String hintGrandBall(String time) {
    return 'Erkennung abgeschlossen (Treffpunkt anhand des Ballgeräuschs gefunden, bei $time s).';
  }

  @override
  String hintGrandBallHip(String time) {
    return 'Erkennung abgeschlossen (Treffpunkt anhand des Ballgeräuschs gefunden, bei $time s), Top gefunden, als sich die Hüfte zu bewegen beginnt.';
  }

  @override
  String get hintGrandMotion =>
      'Erkennung abgeschlossen (Ton nicht verwertbar: Treffpunkt anhand der Bewegung geschätzt, weniger genau).';

  @override
  String get hintGrandMotionHip =>
      'Erkennung abgeschlossen (Ton nicht verwertbar: Treffpunkt anhand der Bewegung geschätzt, weniger genau), Top gefunden, als sich die Hüfte zu bewegen beginnt.';

  @override
  String errOpenCamera(String detail) {
    return 'Kamera konnte nicht geöffnet werden ($detail).';
  }

  @override
  String errOpenGallery(String detail) {
    return 'Galerie konnte nicht geöffnet werden ($detail).';
  }

  @override
  String errAnalyze(String detail) {
    return 'Dieses Video konnte nicht analysiert werden ($detail).';
  }

  @override
  String get failUnreadable => 'Video nicht lesbar';

  @override
  String get failTooShort => 'Video zu kurz';

  @override
  String get failNoMotion => 'keine Bewegung erkannt';

  @override
  String get resultOrder =>
      'Die Reihenfolge muss sein: Start, Top, Treffpunkt.';

  @override
  String resultRhythm(String up, String down, String ratio, String total) {
    return 'Dein Tempo: Rückschwung $up s, Abschwung $down s, Verhältnis $ratio:1 (Schwung $total s).';
  }

  @override
  String resultMetroSet(String mode, int ratio, String up, String down) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand':
            'Das Metronom ist auf dein Zieltempo für den vollen Schwung eingestellt, $ratio:1: Rückschwung $up s, Abschwung $down s.',
        'other':
            'Das Metronom ist auf dein Zieltempo beim Putten eingestellt, $ratio:1: Rückschwung $up s, Abschwung $down s.',
      },
    );
    return '$_temp0';
  }

  @override
  String adviceClose(int ratio) {
    return 'Dein Tempo liegt schon nah an $ratio:1, mach weiter so.';
  }

  @override
  String adviceGrandSlow(String delta, String from, String to) {
    return 'Dein Rückschwung ist zu langsam: Beschleunige ihn um etwa $delta s (von $from s auf $to s) und behalte denselben Abschwung bei.';
  }

  @override
  String adviceGrandFast(String delta, String from, String to) {
    return 'Dein Rückschwung ist zu schnell: Verlangsame ihn um etwa $delta s (von $from s auf $to s) und behalte denselben Abschwung bei.';
  }

  @override
  String advicePuttSlow(String from, String to) {
    return 'Dein Rückschwung ist im Verhältnis zum Abschwung zu lang. Nimm den Putter etwas zügiger zurück (etwa $to s statt $from s) oder lass ihn sanfter nach vorn schwingen, ohne ihn zum Ball zu schieben.';
  }

  @override
  String advicePuttFast(String from, String to) {
    return 'Du nimmst den Putter im Verhältnis zum Abschwung zu schnell zurück. Lass dir beim Zurücknehmen mehr Zeit (etwa $to s statt $from s) oder beschleunige entschlossener durch den Ball.';
  }

  @override
  String historyTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'Verlauf · voller Schwung',
        'other': 'Verlauf · Putten',
      },
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Noch keine Analyse. Jedes analysierte Video fügt diesem Diagramm einen Punkt hinzu (Verhältnis Rückschwung : Abschwung).';

  @override
  String get historyClear => 'Diesen Verlauf löschen';

  @override
  String historyClearTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'Verlauf des vollen Schwungs löschen?',
        'other': 'Verlauf des Puttens löschen?',
      },
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get erase => 'Löschen';

  @override
  String get tempoOk => 'Im Ziel';

  @override
  String get tempoSlow => 'Zu langsam';

  @override
  String get tempoFast => 'Zu schnell';

  @override
  String chartTarget(int target) {
    return 'Ziel $target:1';
  }

  @override
  String priceClause(String price) {
    return ': $price';
  }

  @override
  String priceLaunch(String price, String regular) {
    return '$price Einführungspreis, danach $regular';
  }

  @override
  String freeIntro(int count, String priceClause) {
    return '🎁 Die ersten $count Videoanalysen sind kostenlos. Danach eine einmalige Zahlung zum Preis eines Korbs Rangebälle$priceClause, und die App analysiert so viele Schwünge, wie du willst, und zeigt deine Fortschritte über die Zeit.';
  }

  @override
  String freeLeft(int left, int count, String priceClause) {
    return '🎁 Kostenlose Analysen: noch $left von $count. Danach eine einmalige Zahlung zum Preis eines Korbs Rangebälle$priceClause, und die App analysiert so viele Schwünge, wie du willst, und zeigt deine Fortschritte über die Zeit.';
  }

  @override
  String freeUsed(int count, String priceClause) {
    return '🔒 Deine $count kostenlosen Analysen sind aufgebraucht. Um weiter deine Schwünge zu analysieren, hol dir unbegrenzte Analysen auf Lebenszeit zum Preis eines Korbs Rangebälle!$priceClause';
  }

  @override
  String priceEndLaunch(String price, String regular) {
    return ' $price Einführungspreis statt $regular.';
  }

  @override
  String priceEnd(String price) {
    return ' $price.';
  }

  @override
  String get unlock => 'Freischalten';

  @override
  String get payTitle => 'Zum Preis eines Korbs Rangebälle';

  @override
  String payLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast noch $count kostenlose Analysen.',
      one: 'Du hast noch 1 kostenlose Analyse.',
    );
    return '$_temp0';
  }

  @override
  String payUsed(int count) {
    return 'Deine $count kostenlosen Analysen sind aufgebraucht.';
  }

  @override
  String get payBody =>
      'Schalte unbegrenzte Videoanalysen mit einer einmaligen Zahlung frei: kein Abo, keine Überraschungen.';

  @override
  String get payLaunchLabel => 'Einführungspreis';

  @override
  String payBuy(String price) {
    return 'Für $price freischalten';
  }

  @override
  String get payRestore => 'Käufe wiederherstellen';

  @override
  String get payLater => 'Später';

  @override
  String get payClose => 'Schließen';

  @override
  String get payThanks => 'Danke, freigeschaltet!';

  @override
  String get payThanksSub => 'Unbegrenzte Videoanalysen, für immer.';

  @override
  String get payContinue => 'Weiter';

  @override
  String get msgBuyUnavailable =>
      'Kauf gerade nicht möglich. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get msgBuyFailed => 'Kauf fehlgeschlagen.';

  @override
  String msgBuyFailedDetail(String detail) {
    return 'Kauf fehlgeschlagen ($detail).';
  }

  @override
  String msgRestoreFailed(String detail) {
    return 'Käufe konnten nicht wiederhergestellt werden ($detail).';
  }

  @override
  String get msgNothingToRestore =>
      'Kein Kauf zum Wiederherstellen in diesem Konto.';

  @override
  String get msgStoreUnavailable => 'Store gerade nicht verfügbar.';
}
