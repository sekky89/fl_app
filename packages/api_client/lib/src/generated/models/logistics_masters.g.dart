// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_masters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsMasters _$LogisticsMastersFromJson(Map<String, dynamic> json) => _LogisticsMasters(
  organizations: (json['organizations'] as List<dynamic>)
      .map((e) => LogisticsOrganization.fromJson(e as Map<String, dynamic>))
      .toList(),
  offices: (json['offices'] as List<dynamic>).map((e) => LogisticsOffice.fromJson(e as Map<String, dynamic>)).toList(),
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

Map<String, dynamic> _$LogisticsMastersToJson(_LogisticsMasters instance) => <String, dynamic>{
  'organizations': instance.organizations,
  'offices': instance.offices,
  'itemVariants': instance.itemVariants,
  'locations': instance.locations,
  'lots': instance.lots,
  'stockStatuses': instance.stockStatuses,
};
