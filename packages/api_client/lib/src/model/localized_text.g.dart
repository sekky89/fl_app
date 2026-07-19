// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'localized_text.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocalizedText extends LocalizedText {
  @override
  final String ja;
  @override
  final String en;

  factory _$LocalizedText([void Function(LocalizedTextBuilder)? updates]) =>
      (LocalizedTextBuilder()..update(updates))._build();

  _$LocalizedText._({required this.ja, required this.en}) : super._();
  @override
  LocalizedText rebuild(void Function(LocalizedTextBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  LocalizedTextBuilder toBuilder() => LocalizedTextBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocalizedText && ja == other.ja && en == other.en;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ja.hashCode);
    _$hash = $jc(_$hash, en.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocalizedText')
          ..add('ja', ja)
          ..add('en', en))
        .toString();
  }
}

class LocalizedTextBuilder implements Builder<LocalizedText, LocalizedTextBuilder> {
  _$LocalizedText? _$v;

  String? _ja;
  String? get ja => _$this._ja;
  set ja(String? ja) => _$this._ja = ja;

  String? _en;
  String? get en => _$this._en;
  set en(String? en) => _$this._en = en;

  LocalizedTextBuilder() {
    LocalizedText._defaults(this);
  }

  LocalizedTextBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ja = $v.ja;
      _en = $v.en;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocalizedText other) {
    _$v = other as _$LocalizedText;
  }

  @override
  void update(void Function(LocalizedTextBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocalizedText build() => _build();

  _$LocalizedText _build() {
    final _$result =
        _$v ??
        _$LocalizedText._(
          ja: BuiltValueNullFieldError.checkNotNull(ja, r'LocalizedText', 'ja'),
          en: BuiltValueNullFieldError.checkNotNull(en, r'LocalizedText', 'en'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
