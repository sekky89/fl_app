import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialSelectionInputCatalogPage,
  path: '[Material]/components',
)
Widget materialSelectionInputOverview(BuildContext context) {
  return MaterialSelectionInputCatalogPage(
    japanese: Localizations.localeOf(context).languageCode == 'ja',
  );
}

class MaterialSelectionInputCatalogPage extends StatefulWidget {
  const MaterialSelectionInputCatalogPage({this.japanese = false, super.key});

  final bool japanese;

  @override
  State<MaterialSelectionInputCatalogPage> createState() =>
      _MaterialSelectionInputCatalogPageState();
}

class _MaterialSelectionInputCatalogPageState
    extends State<MaterialSelectionInputCatalogPage> {
  bool _checked = true;
  bool _switched = true;
  int _radioValue = 1;
  double _sliderValue = 0.6;
  RangeValues _rangeValues = const RangeValues(0.2, 0.8);
  Set<String> _segments = <String>{'Day'};
  String _dropdownValue = 'Standard';
  bool _filterSelected = true;
  bool _choiceSelected = true;

  @override
  Widget build(BuildContext context) {
    final japanese = widget.japanese;
    String text(String english, String japaneseText) =>
        japanese ? japaneseText : english;

    return MaterialCatalogPage(
      id: 'selection-input',
      title: text('Selection and input', '選択と入力'),
      description: text(
        'Selection controls, chips, text inputs, menus, search, and pickers.',
        '選択コントロール、チップ、テキスト入力、メニュー、検索、ピッカー。',
      ),
      sections: [
        MaterialCatalogSection(
          id: 'selection-input.binary',
          title: text('Checkboxes and switches', 'チェックボックスとスイッチ'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.small,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _LabeledControl(
                label: _checked
                    ? text('Checked', 'チェック済み')
                    : text('Unchecked', '未チェック'),
                control: Checkbox(
                  value: _checked,
                  onChanged: (value) =>
                      setState(() => _checked = value ?? false),
                ),
              ),
              _LabeledControl(
                label: text('Indeterminate', '中間状態'),
                control: const Checkbox(
                  tristate: true,
                  value: null,
                  onChanged: _ignoreBool,
                ),
              ),
              _LabeledControl(
                label: text('Disabled', '無効'),
                control: const Checkbox(value: false, onChanged: null),
              ),
              _LabeledControl(
                label: _switched ? text('On', 'オン') : text('Off', 'オフ'),
                control: Switch(
                  key: const ValueKey<String>('material.selection.switch'),
                  value: _switched,
                  onChanged: (value) => setState(() => _switched = value),
                ),
              ),
              _LabeledControl(
                label: text('Disabled', '無効'),
                control: const Switch(value: false, onChanged: null),
              ),
              _LabeledControl(
                label: text('Adaptive checkbox', '適応型チェックボックス'),
                control: const Checkbox.adaptive(
                  value: true,
                  onChanged: _ignoreBool,
                ),
              ),
              _LabeledControl(
                label: text('Adaptive switch', '適応型スイッチ'),
                control: const Switch.adaptive(
                  value: true,
                  onChanged: _ignoreBool,
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.radio',
          title: text('Radio buttons', 'ラジオボタン'),
          child: RadioGroup<int>(
            groupValue: _radioValue,
            onChanged: (value) {
              if (value != null) setState(() => _radioValue = value);
            },
            child: Wrap(
              alignment: materialCatalogWrap,
              spacing: AppSpacing.medium,
              runSpacing: AppSpacing.small,
              children: [
                _LabeledControl(
                  label: text('Option A', '選択肢 A'),
                  control: const Radio<int>(value: 1),
                ),
                _LabeledControl(
                  label: text('Option B', '選択肢 B'),
                  control: const Radio<int>(value: 2),
                ),
                _LabeledControl(
                  label: text('Disabled', '無効'),
                  control: const Radio<int>(value: 3, enabled: false),
                ),
                _LabeledControl(
                  label: text('Adaptive', '適応型'),
                  control: const Radio<int>.adaptive(value: 4),
                ),
              ],
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.sliders',
          title: text('Sliders', 'スライダー'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Discrete', '段階的'),
                child: Slider(
                  value: _sliderValue,
                  label: '${(_sliderValue * 100).round()}%',
                  divisions: 10,
                  onChanged: (value) => setState(() => _sliderValue = value),
                ),
              ),
              MaterialVariantGroup(
                label: text('Disabled', '無効'),
                child: const Slider(value: 0.4, onChanged: null),
              ),
              MaterialVariantGroup(
                label: text('Range', '範囲'),
                child: RangeSlider(
                  values: _rangeValues,
                  labels: RangeLabels(
                    '${(_rangeValues.start * 100).round()}%',
                    '${(_rangeValues.end * 100).round()}%',
                  ),
                  divisions: 10,
                  onChanged: (value) => setState(() => _rangeValues = value),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.segmented',
          title: text('Segmented button', 'セグメントボタン'),
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'Day', label: Text(text('Day', '日'))),
              ButtonSegment(value: 'Week', label: Text(text('Week', '週'))),
              ButtonSegment(value: 'Month', label: Text(text('Month', '月'))),
            ],
            selected: _segments,
            onSelectionChanged: (value) => setState(() => _segments = value),
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.chips',
          title: text('Chips', 'チップ'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              FilterChip(
                avatar: const Icon(Icons.filter_alt_outlined),
                label: Text(text('Filter', 'フィルター')),
                selected: _filterSelected,
                onSelected: (value) => setState(() => _filterSelected = value),
              ),
              ChoiceChip(
                avatar: const Icon(Icons.check),
                label: Text(text('Choice', '選択')),
                selected: _choiceSelected,
                onSelected: (value) => setState(() => _choiceSelected = value),
              ),
              InputChip(
                avatar: const Icon(Icons.person_outline),
                label: Text(text('Input', '入力')),
                onDeleted: _doNothing,
              ),
              ActionChip(
                avatar: const Icon(Icons.refresh),
                label: Text(text('Action', 'アクション')),
                onPressed: _doNothing,
              ),
              FilterChip(
                label: Text(text('Disabled', '無効')),
                selected: false,
                onSelected: null,
              ),
              ActionChip.elevated(
                label: Text(text('Elevated action', '立体アクション')),
                onPressed: _doNothing,
              ),
              FilterChip.elevated(
                label: Text(text('Elevated filter', '立体フィルター')),
                selected: _filterSelected,
                onSelected: (value) => setState(() => _filterSelected = value),
              ),
              ChoiceChip.elevated(
                label: Text(text('Elevated choice', '立体選択')),
                selected: _choiceSelected,
                onSelected: (value) => setState(() => _choiceSelected = value),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.text-fields',
          title: text('Text fields', 'テキストフィールド'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            children: [
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    labelText: text('Standard', '標準'),
                    hintText: text('Enter a value', '値を入力'),
                    helperText: text('Helper text', '補助テキスト'),
                    prefixIcon: const Icon(Icons.edit_outlined),
                    suffixIcon: const Icon(Icons.clear),
                  ),
                ),
              ),
              SizedBox(
                width: 280,
                child: TextFormField(
                  initialValue: text('Form value', 'フォームの値'),
                  decoration: InputDecoration(
                    labelText: text('Text form field', 'フォーム入力欄'),
                    counterText: text('Form field', 'フォームフィールド'),
                  ),
                ),
              ),
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    labelText: text('Filled', '塗りつぶし'),
                    hintText: text('Enter a value', '値を入力'),
                  ),
                ),
              ),
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    labelText: text('Error', 'エラー'),
                    errorText: text('Validation message', '検証メッセージ'),
                  ),
                ),
              ),
              SizedBox(
                width: 280,
                child: TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: text('Multiline', '複数行'),
                    alignLabelWithHint: true,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppRadii.medium),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 280,
                child: TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: text('Disabled', '無効'),
                  ),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.dropdown-search',
          title: text('Dropdown and search', 'ドロップダウンと検索'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 280,
                child: DropdownMenu<String>(
                  expandedInsets: EdgeInsets.zero,
                  label: Text(text('Dropdown menu', 'ドロップダウンメニュー')),
                  initialSelection: _dropdownValue,
                  dropdownMenuEntries: [
                    DropdownMenuEntry(
                      value: 'Compact',
                      label: text('Compact', 'コンパクト'),
                    ),
                    DropdownMenuEntry(
                      value: 'Standard',
                      label: text('Standard', '標準'),
                    ),
                    DropdownMenuEntry(
                      value: 'Comfortable',
                      label: text('Comfortable', 'ゆったり'),
                    ),
                  ],
                  onSelected: (value) {
                    if (value != null) setState(() => _dropdownValue = value);
                  },
                ),
              ),
              SizedBox(
                width: 280,
                child: DropdownMenu<String>(
                  enabled: false,
                  expandedInsets: EdgeInsets.zero,
                  label: Text(text('Disabled dropdown', '無効なドロップダウン')),
                  dropdownMenuEntries: [
                    DropdownMenuEntry(
                      value: 'Disabled',
                      label: text('Disabled', '無効'),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 280,
                child: SearchBar(
                  hintText: text('Search bar', '検索バー'),
                  leading: const Icon(Icons.search),
                  trailing: const [Icon(Icons.mic_none)],
                ),
              ),
              SizedBox(
                width: 280,
                child: SearchAnchor.bar(
                  barHintText: text('Search anchor', '検索候補'),
                  suggestionsBuilder: (context, controller) => [
                    ListTile(title: Text(text('First suggestion', '最初の候補'))),
                    ListTile(title: Text(text('Second suggestion', '次の候補'))),
                  ],
                ),
              ),
              SizedBox(
                width: 280,
                child: Autocomplete<String>(
                  initialValue: TextEditingValue(text: text('Al', 'あ')),
                  optionsBuilder: (value) => [
                    text('Alpha', 'あお'),
                    text('Alpine', 'あか'),
                    text('Beta', 'いろ'),
                  ].where((option) => option.startsWith(value.text)),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'selection-input.pickers',
          title: text('Date and time pickers', '日付と時刻のピッカー'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              OutlinedButton.icon(
                onPressed: () => _showDatePicker(context),
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(text('Show date picker', '日付ピッカーを表示')),
              ),
              OutlinedButton.icon(
                onPressed: () => _showDateRangePicker(context),
                icon: const Icon(Icons.date_range_outlined),
                label: Text(text('Show date range picker', '日付範囲ピッカーを表示')),
              ),
              OutlinedButton.icon(
                onPressed: () => _showTimePicker(context),
                icon: const Icon(Icons.schedule_outlined),
                label: Text(text('Show time picker', '時刻ピッカーを表示')),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static void _doNothing() {}
  static void _ignoreBool(bool? value) {}

  Future<void> _showDatePicker(BuildContext context) async {
    await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 8, 15),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
  }

  Future<void> _showDateRangePicker(BuildContext context) async {
    await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDateRange: DateTimeRange(
        start: DateTime(2026, 8, 10),
        end: DateTime(2026, 8, 15),
      ),
    );
  }

  Future<void> _showTimePicker(BuildContext context) async {
    await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 30),
    );
  }
}

class _LabeledControl extends StatelessWidget {
  const _LabeledControl({required this.label, required this.control});

  final String label;
  final Widget control;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [control, Text(label)],
    );
  }
}
