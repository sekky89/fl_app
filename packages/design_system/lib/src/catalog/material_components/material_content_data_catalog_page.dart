import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialContentDataCatalogPage,
  path: '[Material]/components',
)
Widget materialContentDataOverview(BuildContext context) {
  return MaterialContentDataCatalogPage(
    japanese: Localizations.localeOf(context).languageCode == 'ja',
  );
}

class MaterialContentDataCatalogPage extends StatefulWidget {
  const MaterialContentDataCatalogPage({required this.japanese, super.key});

  final bool japanese;

  @override
  State<MaterialContentDataCatalogPage> createState() =>
      _MaterialContentDataCatalogPageState();
}

class _MaterialContentDataCatalogPageState
    extends State<MaterialContentDataCatalogPage> {
  late final _CatalogDataSource _dataSource;
  bool _panelExpanded = false;
  int _step = 1;

  @override
  void initState() {
    super.initState();
    _dataSource = _CatalogDataSource(japanese: widget.japanese);
  }

  @override
  void didUpdateWidget(covariant MaterialContentDataCatalogPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.japanese != widget.japanese) {
      _dataSource.updateLanguage(widget.japanese);
    }
  }

  @override
  void dispose() {
    _dataSource.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final japanese = widget.japanese;
    final textScaler = MediaQuery.textScalerOf(context);
    final dataTableWidth = textScaler.scale(480);
    final paginatedTableWidth = textScaler.scale(720);
    String text(String english, String japaneseText) =>
        japanese ? japaneseText : english;

    return MaterialCatalogPage(
      id: 'content-data',
      title: text('Containment and data', 'コンテナとデータ'),
      description: text(
        'Cards, lists, expansion, tables, steppers, carousels, and content primitives.',
        'カード、リスト、展開、テーブル、ステッパー、カルーセル、コンテンツプリミティブ。',
      ),
      sections: [
        MaterialCatalogSection(
          id: 'content-data.cards',
          title: text('Cards', 'カード'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            children: [
              _ExampleCard(
                label: text('Elevated', '立体'),
                japanese: japanese,
                card: Card(
                  child: _CardContents(
                    label: text('Elevated', '立体'),
                    japanese: japanese,
                  ),
                ),
              ),
              _ExampleCard(
                label: text('Filled', '塗りつぶし'),
                japanese: japanese,
                card: Card.filled(
                  child: _CardContents(
                    label: text('Filled', '塗りつぶし'),
                    japanese: japanese,
                  ),
                ),
              ),
              _ExampleCard(
                label: text('Outlined', 'アウトライン'),
                japanese: japanese,
                card: Card.outlined(
                  child: _CardContents(
                    label: text('Outlined', 'アウトライン'),
                    japanese: japanese,
                  ),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.list-tiles',
          title: text('List tiles', 'リストタイル'),
          child: Card.outlined(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(title: Text(text('One-line list tile', '1行リストタイル'))),
                const Divider(height: 1),
                ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(text('Two-line list tile', '2行リストタイル')),
                  subtitle: Text(text('Supporting text', '補足テキスト')),
                  trailing: const Icon(Icons.chevron_right),
                ),
                const Divider(height: 1),
                ListTile(
                  isThreeLine: true,
                  leading: const Icon(Icons.article_outlined),
                  title: Text(text('Three-line list tile', '3行リストタイル')),
                  subtitle: Text(
                    text(
                      'Supporting text that wraps onto another line for comparison.',
                      '比較用に別の行へ折り返される補足テキスト。',
                    ),
                  ),
                  trailing: const Checkbox(value: true, onChanged: _ignoreBool),
                ),
                const Divider(height: 1),
                ListTile(
                  selected: true,
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(text('Selected list tile', '選択済みのリストタイル')),
                ),
                ListTile(
                  enabled: false,
                  leading: const Icon(Icons.block),
                  title: Text(text('Disabled list tile', '無効なリストタイル')),
                ),
              ],
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.expansion',
          title: text('Expansion', '展開'),
          child: Column(
            children: [
              Card.outlined(
                child: ExpansionTile(
                  leading: const Icon(Icons.folder_outlined),
                  title: Text(text('Expansion tile', '展開タイル')),
                  subtitle: Text(text('Tap to reveal content', 'タップして内容を表示')),
                  children: [
                    ListTile(title: Text(text('Expanded child', '展開された子要素'))),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.medium),
              ExpansionPanelList(
                expansionCallback: (index, expanded) =>
                    setState(() => _panelExpanded = !expanded),
                children: [
                  ExpansionPanel(
                    isExpanded: _panelExpanded,
                    headerBuilder: (context, expanded) =>
                        ListTile(title: Text(text('Expansion panel', '展開パネル'))),
                    body: ListTile(
                      title: Text(text('Panel content', 'パネルの内容')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.table',
          title: text('Data table', 'データテーブル'),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: dataTableWidth,
              child: DataTable(
                sortColumnIndex: 0,
                sortAscending: true,
                columns: [
                  DataColumn(label: Text(text('Name', '名前'))),
                  DataColumn(label: Text(text('Status', '状態'))),
                  DataColumn(label: Text(text('Count', '件数')), numeric: true),
                ],
                rows: [
                  DataRow(
                    selected: true,
                    onSelectChanged: _ignoreBool,
                    cells: [
                      DataCell(Text(text('Alpha', 'アルファ'))),
                      DataCell(Text(text('Active', '有効'))),
                      const DataCell(Text('12')),
                    ],
                  ),
                  DataRow(
                    onSelectChanged: _ignoreBool,
                    cells: [
                      DataCell(Text(text('Beta', 'ベータ'))),
                      DataCell(Text(text('Paused', '一時停止'))),
                      const DataCell(Text('7')),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.paginated-table',
          title: text('Paginated data table', 'ページ分割付きデータテーブル'),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: paginatedTableWidth,
              child: PaginatedDataTable(
                header: Text(text('Paginated rows', 'ページ分割された行')),
                rowsPerPage: 2,
                availableRowsPerPage: const [2],
                columns: [
                  DataColumn(label: Text(text('Name', '名前'))),
                  DataColumn(label: Text(text('Status', '状態'))),
                  DataColumn(label: Text(text('Count', '件数')), numeric: true),
                ],
                source: _dataSource,
              ),
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.stepper',
          title: text('Stepper', 'ステッパー'),
          child: Stepper(
            physics: const NeverScrollableScrollPhysics(),
            currentStep: _step,
            controlsBuilder: (context, details) => Padding(
              padding: const EdgeInsets.only(top: AppSpacing.medium),
              child: Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.small,
                children: [
                  FilledButton(
                    onPressed: details.onStepContinue,
                    child: Text(text('Continue', '次へ')),
                  ),
                  TextButton(
                    onPressed: details.onStepCancel,
                    child: Text(text('Cancel', '戻る')),
                  ),
                ],
              ),
            ),
            onStepTapped: (value) => setState(() => _step = value),
            onStepContinue: () {
              if (_step < 2) setState(() => _step += 1);
            },
            onStepCancel: () {
              if (_step > 0) setState(() => _step -= 1);
            },
            steps: [
              Step(
                title: Text(text('Account', 'アカウント')),
                content: Text(text('Completed step content', '完了したステップの内容')),
                state: StepState.complete,
                isActive: true,
              ),
              Step(
                title: Text(text('Details', '詳細')),
                content: Text(text('Current step content', '現在のステップの内容')),
                state: StepState.editing,
                isActive: true,
              ),
              Step(
                title: Text(text('Review', '確認')),
                content: Text(text('Upcoming step content', '次のステップの内容')),
                state: StepState.indexed,
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.carousel',
          title: text('Carousel', 'カルーセル'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Standard', '標準'),
                child: SizedBox(
                  height: 160,
                  child: CarouselView(
                    itemExtent: 220,
                    children: [
                      _CarouselItem(label: text('First', '1番目')),
                      _CarouselItem(label: text('Second', '2番目')),
                      _CarouselItem(label: text('Third', '3番目')),
                    ],
                  ),
                ),
              ),
              MaterialVariantGroup(
                label: text('Weighted', '重み付け'),
                child: SizedBox(
                  height: 160,
                  child: CarouselView.weighted(
                    flexWeights: [1, 2, 1],
                    children: [
                      _CarouselItem(label: text('First', '1番目')),
                      _CarouselItem(label: text('Second', '2番目')),
                      _CarouselItem(label: text('Third', '3番目')),
                      _CarouselItem(label: text('Fourth', '4番目')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'content-data.content',
          title: text('Content primitives', 'コンテンツプリミティブ'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.large,
            runSpacing: AppSpacing.large,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const CircleAvatar(child: Text('A')),
              const CircleAvatar(child: Icon(Icons.person)),
              const Badge(child: Icon(Icons.mail_outline)),
              Badge.count(
                count: 12,
                child: const Icon(Icons.notifications_outlined),
              ),
              const Badge(
                isLabelVisible: false,
                child: Icon(Icons.info_outline),
              ),
              Tooltip(
                message: text('Tooltip message', 'ツールチップのメッセージ'),
                child: const Icon(Icons.help_outline),
              ),
              const SizedBox(width: 160, child: Divider()),
              const SizedBox(height: 64, child: VerticalDivider()),
              SizedBox(
                width: 180,
                height: 140,
                child: GridTile(
                  header: GridTileBar(
                    title: Text(text('Grid header', 'グリッドのヘッダー')),
                  ),
                  footer: GridTileBar(
                    title: Text(text('Grid footer', 'グリッドのフッター')),
                  ),
                  child: const Icon(Icons.image_outlined, size: 56),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static void _ignoreBool(bool? value) {}
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.label,
    required this.card,
    required this.japanese,
  });

  final String label;
  final Widget card;
  final bool japanese;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: japanese ? '$label カード' : '$label card',
      child: SizedBox(width: 180, child: card),
    );
  }
}

class _CardContents extends StatelessWidget {
  const _CardContents({required this.label, required this.japanese});

  final String label;
  final bool japanese;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.small),
          Text(japanese ? '補足テキスト' : 'Supporting text'),
        ],
      ),
    );
  }
}

class _CarouselItem extends StatelessWidget {
  const _CarouselItem({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(child: Center(child: Text(label)));
  }
}

class _CatalogDataSource extends DataTableSource {
  _CatalogDataSource({required this.japanese});

  bool japanese;

  void updateLanguage(bool value) {
    if (japanese == value) return;
    japanese = value;
    notifyListeners();
  }

  static const _rows = <(String, String, int)>[
    ('Alpha', 'Active', 12),
    ('Beta', 'Paused', 7),
    ('Gamma', 'Active', 24),
    ('Delta', 'Draft', 3),
  ];

  @override
  DataRow? getRow(int index) {
    if (index >= _rows.length) return null;
    final row = _rows[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text(_name(row.$1))),
        DataCell(Text(_status(row.$2))),
        DataCell(Text('${row.$3}')),
      ],
    );
  }

  String _name(String value) {
    if (!japanese) return value;
    return switch (value) {
      'Alpha' => 'アルファ',
      'Beta' => 'ベータ',
      'Gamma' => 'ガンマ',
      'Delta' => 'デルタ',
      _ => value,
    };
  }

  String _status(String value) {
    if (!japanese) return value;
    return switch (value) {
      'Active' => '有効',
      'Paused' => '一時停止',
      'Draft' => '下書き',
      _ => value,
    };
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => _rows.length;

  @override
  int get selectedRowCount => 0;
}
