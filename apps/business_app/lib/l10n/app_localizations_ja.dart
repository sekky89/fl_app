// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'FieldFlow';

  @override
  String get loginTitle => 'おかえりなさい';

  @override
  String get loginDescription => 'ログインすると利用可能な業務メニューを読み込みます。';

  @override
  String get loginAction => 'ログイン';

  @override
  String get loadingSession => '業務情報を読み込んでいます';

  @override
  String get menuTitle => '業務メニュー';

  @override
  String menuGreeting(String name) {
    return 'こんにちは、$nameさん';
  }

  @override
  String get menuDescription => '開始する業務を選択してください。';

  @override
  String get logout => 'ログアウト';

  @override
  String get retry => '再試行';

  @override
  String get configurationError => '業務設定を読み込めませんでした。';

  @override
  String get stepOneCaption => 'ステップ 1 / 2';

  @override
  String get stepTwoCaption => 'ステップ 2 / 2';

  @override
  String itemsCount(int count) {
    return '$count件';
  }

  @override
  String get emptyList => '表示する項目がありません。';

  @override
  String get loadError => '一覧を読み込めませんでした。';

  @override
  String selectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get previewAction => 'アクションを確認';

  @override
  String get previewMessage => '実行処理はAPI契約の確定後に接続します。';
}
