// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_allocation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkAllocation _$WorkAllocationFromJson(Map<String, dynamic> json) =>
    _WorkAllocation(
      documentLineId: json['documentLineId'] as String,
      workLineId: json['workLineId'] as String,
      allocatedQuantity: json['allocatedQuantity'] as String,
    );

Map<String, dynamic> _$WorkAllocationToJson(_WorkAllocation instance) =>
    <String, dynamic>{
      'documentLineId': instance.documentLineId,
      'workLineId': instance.workLineId,
      'allocatedQuantity': instance.allocatedQuantity,
    };
