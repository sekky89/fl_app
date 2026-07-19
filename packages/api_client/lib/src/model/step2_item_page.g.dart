// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step2_item_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Step2ItemPage extends Step2ItemPage {
  @override
  final ItemReference step1Item;
  @override
  final BuiltList<Step2Item> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$Step2ItemPage([void Function(Step2ItemPageBuilder)? updates]) =>
      (Step2ItemPageBuilder()..update(updates))._build();

  _$Step2ItemPage._({required this.step1Item, required this.items, this.nextCursor, required this.hasMore}) : super._();
  @override
  Step2ItemPage rebuild(void Function(Step2ItemPageBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  Step2ItemPageBuilder toBuilder() => Step2ItemPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Step2ItemPage &&
        step1Item == other.step1Item &&
        items == other.items &&
        nextCursor == other.nextCursor &&
        hasMore == other.hasMore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, step1Item.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Step2ItemPage')
          ..add('step1Item', step1Item)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class Step2ItemPageBuilder implements Builder<Step2ItemPage, Step2ItemPageBuilder> {
  _$Step2ItemPage? _$v;

  ItemReferenceBuilder? _step1Item;
  ItemReferenceBuilder get step1Item => _$this._step1Item ??= ItemReferenceBuilder();
  set step1Item(ItemReferenceBuilder? step1Item) => _$this._step1Item = step1Item;

  ListBuilder<Step2Item>? _items;
  ListBuilder<Step2Item> get items => _$this._items ??= ListBuilder<Step2Item>();
  set items(ListBuilder<Step2Item>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  Step2ItemPageBuilder() {
    Step2ItemPage._defaults(this);
  }

  Step2ItemPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _step1Item = $v.step1Item.toBuilder();
      _items = $v.items.toBuilder();
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Step2ItemPage other) {
    _$v = other as _$Step2ItemPage;
  }

  @override
  void update(void Function(Step2ItemPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Step2ItemPage build() => _build();

  _$Step2ItemPage _build() {
    _$Step2ItemPage _$result;
    try {
      _$result =
          _$v ??
          _$Step2ItemPage._(
            step1Item: step1Item.build(),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(hasMore, r'Step2ItemPage', 'hasMore'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'step1Item';
        step1Item.build();
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Step2ItemPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
