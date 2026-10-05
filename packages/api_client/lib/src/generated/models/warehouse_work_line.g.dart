// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_work_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WarehouseWorkLine _$WarehouseWorkLineFromJson(Map<String, dynamic> json) =>
    _WarehouseWorkLine(
      workLineId: json['workLineId'] as String,
      lineNo: (json['lineNo'] as num).toInt(),
      ownerPartyId: json['ownerPartyId'] as String,
      productId: json['productId'] as String,
      lotId: json['lotId'] as String?,
      sourceLocationId: json['sourceLocationId'] as String?,
      destinationLocationId: json['destinationLocationId'] as String?,
      plannedQuantity: json['plannedQuantity'] as String,
      confirmedQuantity: json['confirmedQuantity'] as String,
      allocations: (json['allocations'] as List<dynamic>)
          .map((e) => WorkAllocation.fromJson(e as Map<String, dynamic>))
          .toList(),
      results: (json['results'] as List<dynamic>)
          .map((e) => WorkResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WarehouseWorkLineToJson(_WarehouseWorkLine instance) =>
    <String, dynamic>{
      'workLineId': instance.workLineId,
      'lineNo': instance.lineNo,
      'ownerPartyId': instance.ownerPartyId,
      'productId': instance.productId,
      'lotId': instance.lotId,
      'sourceLocationId': instance.sourceLocationId,
      'destinationLocationId': instance.destinationLocationId,
      'plannedQuantity': instance.plannedQuantity,
      'confirmedQuantity': instance.confirmedQuantity,
      'allocations': instance.allocations,
      'results': instance.results,
    };
