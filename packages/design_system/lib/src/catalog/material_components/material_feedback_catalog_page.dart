import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialFeedbackCatalogPage,
  path: '[Material]/components',
)
Widget materialFeedbackOverview(BuildContext context) {
  return const MaterialFeedbackCatalogPage();
}

class MaterialFeedbackCatalogPage extends StatefulWidget {
  const MaterialFeedbackCatalogPage({super.key});

  @override
  State<MaterialFeedbackCatalogPage> createState() =>
      _MaterialFeedbackCatalogPageState();
}

class _MaterialFeedbackCatalogPageState
    extends State<MaterialFeedbackCatalogPage> {
  bool _menuChecked = true;
  int _menuRadio = 1;

  @override
  Widget build(BuildContext context) {
    final isJapanese = _isJapanese(context);

    // Widgetbook previews do not provide this catalog page with a Scaffold.
    // Keep the messenger and its registered Scaffold together so SnackBars can
    // reliably resolve a presentation surface.
    return ScaffoldMessenger(
      child: Scaffold(
        body: Builder(
          builder: (context) => MaterialCatalogPage(
            id: 'feedback',
            title: _localized(
              isJapanese,
              'Feedback and overlays',
              'フィードバックとオーバーレイ',
            ),
            description: _localized(
              isJapanese,
              'Dialogs, sheets, banners, snackbars, menus, and progress indicators.',
              'ダイアログ、シート、バナー、スナックバー、メニュー、進行状況インジケーター。',
            ),
            sections: [
              MaterialCatalogSection(
                id: 'feedback.dialogs',
                title: _localized(isJapanese, 'Dialogs', 'ダイアログ'),
                child: Wrap(
                  alignment: materialCatalogWrap,
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    OutlinedButton(
                      onPressed: () => _showAlertDialog(context, isJapanese),
                      child: Text(
                        _localized(isJapanese, 'Alert dialog', 'アラートダイアログ'),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () => _showSimpleDialog(context, isJapanese),
                      child: Text(
                        _localized(isJapanese, 'Simple dialog', 'シンプルダイアログ'),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          _showFullscreenDialog(context, isJapanese),
                      child: Text(
                        _localized(isJapanese, 'Fullscreen dialog', '全画面ダイアログ'),
                      ),
                    ),
                  ],
                ),
              ),
              MaterialCatalogSection(
                id: 'feedback.bottom-sheets',
                title: _localized(isJapanese, 'Bottom sheets', 'ボトムシート'),
                child: Wrap(
                  alignment: materialCatalogWrap,
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    OutlinedButton(
                      onPressed: () =>
                          _showModalBottomSheet(context, isJapanese),
                      child: Text(
                        _localized(
                          isJapanese,
                          'Modal bottom sheet',
                          'モーダルボトムシート',
                        ),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          _showPersistentBottomSheet(context, isJapanese),
                      child: Text(
                        _localized(
                          isJapanese,
                          'Persistent bottom sheet',
                          '固定ボトムシート',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              MaterialCatalogSection(
                id: 'feedback.snackbars',
                title: _localized(isJapanese, 'Snackbars', 'スナックバー'),
                child: Wrap(
                  alignment: materialCatalogWrap,
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    OutlinedButton(
                      onPressed: () => _showSnackbar(context, isJapanese),
                      child: Text(
                        _localized(isJapanese, 'Fixed snackbar', '固定スナックバー'),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          _showSnackbar(context, isJapanese, floating: true),
                      child: Text(
                        _localized(
                          isJapanese,
                          'Floating snackbar',
                          'フローティングスナックバー',
                        ),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          _showSnackbar(context, isJapanese, withAction: true),
                      child: Text(
                        _localized(
                          isJapanese,
                          'Snackbar with action',
                          'アクション付きスナックバー',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              MaterialCatalogSection(
                id: 'feedback.banner',
                title: _localized(isJapanese, 'Material banner', 'マテリアルバナー'),
                child: MaterialBanner(
                  leading: const Icon(Icons.wifi_off_outlined),
                  content: Text(
                    _localized(
                      isJapanese,
                      'Connection was lost. Some information may be out of date.',
                      '接続が切断されました。一部の情報が最新でない場合があります。',
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: _doNothing,
                      child: Text(_localized(isJapanese, 'Dismiss', '閉じる')),
                    ),
                    TextButton(
                      onPressed: _doNothing,
                      child: Text(_localized(isJapanese, 'Retry', '再試行')),
                    ),
                  ],
                ),
              ),
              MaterialCatalogSection(
                id: 'feedback.menus',
                title: _localized(isJapanese, 'Menus', 'メニュー'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MaterialVariantGroup(
                      label: _localized(isJapanese, 'Menu bar', 'メニューバー'),
                      child: MenuBar(
                        children: [
                          SubmenuButton(
                            menuChildren: [
                              MenuItemButton(
                                leadingIcon: const Icon(Icons.add),
                                onPressed: _doNothing,
                                child: Text(
                                  _localized(isJapanese, 'New', '新規'),
                                ),
                              ),
                              MenuItemButton(
                                leadingIcon: const Icon(Icons.folder_open),
                                onPressed: _doNothing,
                                child: Text(
                                  _localized(isJapanese, 'Open', '開く'),
                                ),
                              ),
                            ],
                            child: Text(_localized(isJapanese, 'File', 'ファイル')),
                          ),
                          MenuItemButton(
                            onPressed: _doNothing,
                            child: Text(_localized(isJapanese, 'Edit', '編集')),
                          ),
                        ],
                      ),
                    ),
                    MaterialVariantGroup(
                      label: _localized(
                        isJapanese,
                        'Anchored and popup menus',
                        'アンカーとポップアップメニュー',
                      ),
                      child: Wrap(
                        alignment: materialCatalogWrap,
                        spacing: AppSpacing.medium,
                        runSpacing: AppSpacing.medium,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          MenuAnchor(
                            menuChildren: [
                              CheckboxMenuButton(
                                value: _menuChecked,
                                onChanged: (value) => setState(
                                  () => _menuChecked = value ?? false,
                                ),
                                child: Text(
                                  _localized(
                                    isJapanese,
                                    'Checkbox item',
                                    'チェックボックス項目',
                                  ),
                                ),
                              ),
                              RadioMenuButton<int>(
                                value: 1,
                                groupValue: _menuRadio,
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() => _menuRadio = value);
                                  }
                                },
                                child: Text(
                                  _localized(isJapanese, 'Radio item', 'ラジオ項目'),
                                ),
                              ),
                              MenuItemButton(
                                onPressed: _doNothing,
                                child: Text(
                                  _localized(isJapanese, 'Menu item', 'メニュー項目'),
                                ),
                              ),
                            ],
                            builder: (context, controller, child) =>
                                FilledButton.tonal(
                                  onPressed: () => controller.isOpen
                                      ? controller.close()
                                      : controller.open(),
                                  child: Text(
                                    _localized(
                                      isJapanese,
                                      'Menu anchor',
                                      'メニューアンカー',
                                    ),
                                  ),
                                ),
                          ),
                          PopupMenuButton<String>(
                            tooltip: _localized(
                              isJapanese,
                              'Popup menu',
                              'ポップアップメニュー',
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text(
                                  _localized(isJapanese, 'Edit', '編集'),
                                ),
                              ),
                              CheckedPopupMenuItem(
                                value: 'selected',
                                checked: true,
                                child: Text(
                                  _localized(isJapanese, 'Selected', '選択済み'),
                                ),
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(
                                  _localized(isJapanese, 'Delete', '削除'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              MaterialCatalogSection(
                id: 'feedback.progress',
                title: _localized(
                  isJapanese,
                  'Progress indicators',
                  '進行状況インジケーター',
                ),
                child: Wrap(
                  alignment: materialCatalogWrap,
                  spacing: AppSpacing.large,
                  runSpacing: AppSpacing.large,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 180,
                      child: MaterialVariantGroup(
                        label: _localized(
                          isJapanese,
                          'Linear determinate',
                          '線形（確定）',
                        ),
                        child: const LinearProgressIndicator(value: 0.65),
                      ),
                    ),
                    SizedBox(
                      width: 180,
                      child: MaterialVariantGroup(
                        label: _localized(
                          isJapanese,
                          'Linear indeterminate',
                          '線形（不確定）',
                        ),
                        child: const LinearProgressIndicator(),
                      ),
                    ),
                    MaterialVariantGroup(
                      label: _localized(
                        isJapanese,
                        'Circular determinate',
                        '円形（確定）',
                      ),
                      child: const CircularProgressIndicator(value: 0.65),
                    ),
                    MaterialVariantGroup(
                      label: _localized(
                        isJapanese,
                        'Circular indeterminate',
                        '円形（不確定）',
                      ),
                      child: const CircularProgressIndicator(),
                    ),
                    MaterialVariantGroup(
                      label: _localized(
                        isJapanese,
                        'Circular adaptive',
                        '円形（適応型）',
                      ),
                      child: const CircularProgressIndicator.adaptive(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _doNothing() {}

  Future<void> _showAlertDialog(BuildContext context, bool isJapanese) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.info_outline),
        title: Text(_localized(isJapanese, 'Alert dialog', 'アラートダイアログ')),
        content: Text(
          _localized(
            isJapanese,
            'Supporting text explains the requested action.',
            '補足テキストで要求された操作を説明します。',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(_localized(isJapanese, 'Cancel', 'キャンセル')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(_localized(isJapanese, 'Confirm', '確認')),
          ),
        ],
      ),
    );
  }

  Future<void> _showSimpleDialog(BuildContext context, bool isJapanese) {
    return showDialog<void>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(_localized(isJapanese, 'Simple dialog', 'シンプルダイアログ')),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(_localized(isJapanese, 'First option', '最初の選択肢')),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(_localized(isJapanese, 'Second option', '2番目の選択肢')),
          ),
        ],
      ),
    );
  }

  Future<void> _showFullscreenDialog(BuildContext context, bool isJapanese) {
    return showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            leading: CloseButton(onPressed: () => Navigator.of(context).pop()),
            title: Text(
              _localized(isJapanese, 'Fullscreen dialog', '全画面ダイアログ'),
            ),
          ),
          body: Center(
            child: Text(
              _localized(
                isJapanese,
                'Fullscreen dialog content',
                '全画面ダイアログの内容',
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showModalBottomSheet(BuildContext context, bool isJapanese) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.large,
            AppSpacing.small,
            AppSpacing.large,
            AppSpacing.large,
          ),
          child: Text(
            _localized(
              isJapanese,
              'Modal bottom sheet content',
              'モーダルボトムシートの内容',
            ),
          ),
        ),
      ),
    );
  }

  void _showPersistentBottomSheet(BuildContext context, bool isJapanese) {
    showBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Text(
          _localized(
            isJapanese,
            'Persistent bottom sheet content',
            '固定ボトムシートの内容',
          ),
        ),
      ),
    );
  }

  void _showSnackbar(
    BuildContext context,
    bool isJapanese, {
    bool floating = false,
    bool withAction = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: floating
              ? SnackBarBehavior.floating
              : SnackBarBehavior.fixed,
          showCloseIcon: !withAction,
          content: Text(
            _localized(isJapanese, 'Snackbar message', 'スナックバーのメッセージ'),
          ),
          action: withAction
              ? SnackBarAction(
                  label: _localized(isJapanese, 'Undo', '元に戻す'),
                  onPressed: _doNothing,
                )
              : null,
        ),
      );
  }
}

bool _isJapanese(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ja';

String _localized(bool isJapanese, String english, String japanese) =>
    isJapanese ? japanese : english;
