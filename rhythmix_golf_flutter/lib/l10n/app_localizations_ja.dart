// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Rhythmix Golf';

  @override
  String get modeGrand => '🏌️ フルスイング';

  @override
  String get modeGrandSub => 'テンポ 3 : 1';

  @override
  String get modePutt => '⛳ パッティング';

  @override
  String get modePuttSub => 'テンポ 2 : 1';

  @override
  String get markerStart => '始動';

  @override
  String get markerTop => 'トップ';

  @override
  String get markerImpact => 'インパクト';

  @override
  String metroTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'メトロノーム · フルスイング 3:1',
        'other': 'メトロノーム · パッティング 2:1',
      },
    );
    return '$_temp0';
  }

  @override
  String get fieldUp => 'バックスイング（秒）';

  @override
  String get fieldDown => 'ダウンスイング（秒）';

  @override
  String get keepRatio => '数値を変えても比率を保つ';

  @override
  String swingSpeed(int percent) {
    return 'スイングの速さ：$percent%';
  }

  @override
  String get resetDefaults => '初期値に戻す';

  @override
  String metroSummary(String up, String down, String ratio, String total) {
    return 'バックスイング $up 秒 · ダウンスイング $down 秒 · 比率 $ratio:1 · スイング $total 秒';
  }

  @override
  String pauseBetween(String seconds) {
    return 'スイング間の休み：$seconds 秒';
  }

  @override
  String get metroStart => 'スタート';

  @override
  String get metroStop => 'ストップ';

  @override
  String get metroHelp =>
      '1回のスイングに3つの音：始動（低音）、バックスイングのトップ（中音）、インパクト（高音）。画面ロック中やマナーモードでも音は鳴り続けます。';

  @override
  String analyzeTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'フルスイングを分析',
        'other': 'パットを分析',
      },
    );
    return '$_temp0';
  }

  @override
  String get filmTip =>
      '📱 正面から（カメラに向かって）撮影してください。スマートフォンを固定し、全身が画面に入るようにして、音もオンにします。ボールの打球音でインパクトを見つけます。より正確に測るには、カメラアプリで60コマ/秒で撮影してから動画を選んでください。';

  @override
  String get btnFilm => '撮影する';

  @override
  String get btnPick => '動画を選ぶ';

  @override
  String get videoIntro =>
      '動画を撮影するか選んでください。アプリがフレームレートを読み取り、すべてのコマを分析して、3つのマーカーを自動で置きます。';

  @override
  String get videoCheck => '各マーカーを確認してください。コマの帯をスライドして正しいコマを探せます。';

  @override
  String get stripHelp =>
      '動画編集ソフトのように、コマの帯をスライドします。始動・トップ・インパクトをタップして選ぶと、スライドに合わせてマーカーが白い線の下のコマに移動します。同じボタンをもう一度タップすると選択を解除します。';

  @override
  String frameLabel(int index, int last, String time) {
    return 'コマ $index / $last · $time 秒';
  }

  @override
  String videoInfo(int width, int height, String fps, String seconds) {
    return '動画：$width × $height · $fps コマ/秒 · $seconds 秒';
  }

  @override
  String get statusLoading => '読み込み中…';

  @override
  String statusAnalyzing(int percent, int done, int total, int seconds) {
    return '分析中… $percent%（コマ $done / $total、$seconds 秒）';
  }

  @override
  String hintFps(String fps) {
    return 'ファイルから読み取ったフレームレート：$fps コマ/秒。';
  }

  @override
  String get hintPutt => '検出完了（パット：音を使わず、動きからマーカーを検出しました）。';

  @override
  String hintGrandBall(String time) {
    return '検出完了（打球音からインパクトを検出：$time 秒）。';
  }

  @override
  String hintGrandBallHip(String time) {
    return '検出完了（打球音からインパクトを検出：$time 秒）。トップは腰が動き始めた瞬間で検出しました。';
  }

  @override
  String get hintGrandMotion => '検出完了（音が使えないため、インパクトは動きから推定しました。精度は下がります）。';

  @override
  String get hintGrandMotionHip =>
      '検出完了（音が使えないため、インパクトは動きから推定しました。精度は下がります）。トップは腰が動き始めた瞬間で検出しました。';

  @override
  String errOpenCamera(String detail) {
    return 'カメラを開けませんでした（$detail）。';
  }

  @override
  String errOpenGallery(String detail) {
    return '写真ライブラリを開けませんでした（$detail）。';
  }

  @override
  String errAnalyze(String detail) {
    return 'この動画を分析できませんでした（$detail）。';
  }

  @override
  String get failUnreadable => '動画を読み込めません';

  @override
  String get failTooShort => '動画が短すぎます';

  @override
  String get failNoMotion => '動きが検出されません';

  @override
  String get resultOrder => '順番は「始動 → トップ → インパクト」にしてください。';

  @override
  String resultRhythm(String up, String down, String ratio, String total) {
    return 'あなたのテンポ：バックスイング $up 秒、ダウンスイング $down 秒、比率 $ratio:1（スイング $total 秒）。';
  }

  @override
  String resultMetroSet(String mode, int ratio, String up, String down) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand':
            'メトロノームをフルスイングの目標テンポ $ratio:1 に設定しました：バックスイング $up 秒、ダウンスイング $down 秒。',
        'other':
            'メトロノームをパッティングの目標テンポ $ratio:1 に設定しました：バックスイング $up 秒、ダウンスイング $down 秒。',
      },
    );
    return '$_temp0';
  }

  @override
  String adviceClose(int ratio) {
    return 'テンポはすでに $ratio:1 に近いです。この調子で続けましょう。';
  }

  @override
  String adviceGrandSlow(String delta, String from, String to) {
    return 'バックスイングが遅すぎます。約 $delta 秒速くして（$from 秒 → $to 秒）、ダウンスイングはそのままにしましょう。';
  }

  @override
  String adviceGrandFast(String delta, String from, String to) {
    return 'バックスイングが速すぎます。約 $delta 秒ゆっくりにして（$from 秒 → $to 秒）、ダウンスイングはそのままにしましょう。';
  }

  @override
  String advicePuttSlow(String from, String to) {
    return 'ダウンスイングに比べてバックスイングが長すぎます。パターをもう少しきびきびと引く（$from 秒ではなく約 $to 秒）か、ボールに向かって押し出さず、もっとゆったり下ろしましょう。';
  }

  @override
  String advicePuttFast(String from, String to) {
    return 'ダウンスイングに比べてパターを引くのが速すぎます。引くときにもっと時間をかける（$from 秒ではなく約 $to 秒）か、ボールを打ち抜くときにもう少しはっきり加速しましょう。';
  }

  @override
  String historyTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': '履歴 · フルスイング',
        'other': '履歴 · パッティング',
      },
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'まだ分析がありません。動画を分析するたびに、このグラフに点（バックスイング : ダウンスイングの比率）が追加されます。';

  @override
  String get historyClear => 'この履歴を消去';

  @override
  String historyClearTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(
      mode,
      {
        'grand': 'フルスイングの履歴を消去しますか？',
        'other': 'パッティングの履歴を消去しますか？',
      },
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get erase => '消去';

  @override
  String get tempoOk => '目標どおり';

  @override
  String get tempoSlow => '遅すぎ';

  @override
  String get tempoFast => '速すぎ';

  @override
  String chartTarget(int target) {
    return '目標 $target:1';
  }

  @override
  String priceClause(String price) {
    return '（$price）';
  }

  @override
  String priceLaunch(String price, String regular) {
    return '発売記念価格 $price、その後 $regular';
  }

  @override
  String freeIntro(int count, String priceClause) {
    return '🎁 最初の $count 回の動画分析は無料です。その後は練習場のボール1カゴ分の値段$priceClauseで一度お支払いいただくだけで、好きなだけスイングを分析し、上達の記録を続けられます。';
  }

  @override
  String freeLeft(int left, int count, String priceClause) {
    return '🎁 無料分析：残り $left 回（全 $count 回）。その後は練習場のボール1カゴ分の値段$priceClauseで一度お支払いいただくだけで、好きなだけスイングを分析し、上達の記録を続けられます。';
  }

  @override
  String freeUsed(int count, String priceClause) {
    return '🔒 $count 回の無料分析を使い切りました。スイングの分析を続けるには、練習場のボール1カゴ分の値段で、無制限の分析を永久に利用できます！$priceClause';
  }

  @override
  String priceEndLaunch(String price, String regular) {
    return ' 発売記念価格 $price（通常 $regular）。';
  }

  @override
  String priceEnd(String price) {
    return ' $price。';
  }

  @override
  String get unlock => 'ロック解除';

  @override
  String get payTitle => '練習場のボール1カゴ分の値段で';

  @override
  String payLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '無料分析は残り $count 回です。',
    );
    return '$_temp0';
  }

  @override
  String payUsed(int count) {
    return '$count 回の無料分析を使い切りました。';
  }

  @override
  String get payBody => '一度のお支払いで動画分析が無制限に。サブスクリプションなし、追加料金なし。';

  @override
  String get payLaunchLabel => '発売記念価格';

  @override
  String payBuy(String price) {
    return '$price でロック解除';
  }

  @override
  String get payRestore => '購入を復元';

  @override
  String get payLater => 'あとで';

  @override
  String get payClose => '閉じる';

  @override
  String get payThanks => 'ありがとうございます。ロックが解除されました！';

  @override
  String get payThanksSub => '動画分析が無制限に、ずっと使えます。';

  @override
  String get payContinue => '続ける';

  @override
  String get msgBuyUnavailable => '現在購入できません。接続を確認して、もう一度お試しください。';

  @override
  String get msgBuyFailed => '購入に失敗しました。';

  @override
  String msgBuyFailedDetail(String detail) {
    return '購入に失敗しました（$detail）。';
  }

  @override
  String msgRestoreFailed(String detail) {
    return '購入を復元できませんでした（$detail）。';
  }

  @override
  String get msgNothingToRestore => 'このアカウントに復元できる購入はありません。';

  @override
  String get msgStoreUnavailable => '現在ストアを利用できません。';
}
