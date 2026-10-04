// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_identifier.freezed.dart';
part 'product_identifier.g.dart';

@Freezed()
abstract class ProductIdentifier with _$ProductIdentifier {
  const factory ProductIdentifier({
    required String productIdentifierId,
    required String productId,
    required String scheme,
    required String code,
    required String? scopePartyId,
  }) = _ProductIdentifier;
  
  factory ProductIdentifier.fromJson(Map<String, Object?> json) => _$ProductIdentifierFromJson(json);
}
