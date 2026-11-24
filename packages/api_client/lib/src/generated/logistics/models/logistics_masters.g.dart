// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_masters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsMasters _$LogisticsMastersFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['organizations', 'offices', 'itemVariants', 'locations', 'lots', 'stockStatuses'],
    requiredKeys: const ['organizations', 'offices', 'itemVariants', 'locations', 'lots', 'stockStatuses'],
    disallowNullValues: const ['organizations', 'offices', 'itemVariants', 'locations', 'lots', 'stockStatuses'],
  );
  return LogisticsMasters(
    organizations: (json['organizations'] as List<dynamic>)
        .map((e) => LogisticsOrganization.fromJson(e as Map<String, dynamic>))
        .toList(),
    offices: (json['offices'] as List<dynamic>)
        .map((e) => LogisticsOffice.fromJson(e as Map<String, dynamic>))
        .toList(),
    itemVariants: (json['itemVariants'] as List<dynamic>)
        .map((e) => LogisticsItemVariant.fromJson(e as Map<String, dynamic>))
        .toList(),
    locations: (json['locations'] as List<dynamic>)
        .map((e) => LogisticsNamedReference.fromJson(e as Map<String, dynamic>))
        .toList(),
    lots: (json['lots'] as List<dynamic>)
        .map((e) => LogisticsNamedReference.fromJson(e as Map<String, dynamic>))
        .toList(),
    stockStatuses: (json['stockStatuses'] as List<dynamic>)
        .map((e) => LogisticsStockStatus.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$LogisticsMastersToJson(LogisticsMasters instance) => <String, dynamic>{
  'organizations': instance.organizations.map((e) => e.toJson()).toList(),
  'offices': instance.offices.map((e) => e.toJson()).toList(),
  'itemVariants': instance.itemVariants.map((e) => e.toJson()).toList(),
  'locations': instance.locations.map((e) => e.toJson()).toList(),
  'lots': instance.lots.map((e) => e.toJson()).toList(),
  'stockStatuses': instance.stockStatuses.map((e) => e.toJson()).toList(),
};
