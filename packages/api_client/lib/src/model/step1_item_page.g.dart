// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step1_item_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Step1ItemPage extends Step1ItemPage {
  @override
  final BuiltList<Step1Item> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$Step1ItemPage([void Function(Step1ItemPageBuilder)? updates]) =>
      (Step1ItemPageBuilder()..update(updates))._build();

  _$Step1ItemPage._({required this.items, this.nextCursor, required this.hasMore}) : super._();
  @override
  Step1ItemPage rebuild(void Function(Step1ItemPageBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  Step1ItemPageBuilder toBuilder() => Step1ItemPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Step1ItemPage && items == other.items && nextCursor == other.nextCursor && hasMore == other.hasMore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Step1ItemPage')
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class Step1ItemPageBuilder implements Builder<Step1ItemPage, Step1ItemPageBuilder> {
  _$Step1ItemPage? _$v;

  ListBuilder<Step1Item>? _items;
  ListBuilder<Step1Item> get items => _$this._items ??= ListBuilder<Step1Item>();
  set items(ListBuilder<Step1Item>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  Step1ItemPageBuilder() {
    Step1ItemPage._defaults(this);
  }

  Step1ItemPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Step1ItemPage other) {
    _$v = other as _$Step1ItemPage;
  }

  @override
  void update(void Function(Step1ItemPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Step1ItemPage build() => _build();

  _$Step1ItemPage _build() {
    _$Step1ItemPage _$result;
    try {
      _$result =
          _$v ??
          _$Step1ItemPage._(
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(hasMore, r'Step1ItemPage', 'hasMore'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Step1ItemPage', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
