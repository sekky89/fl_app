// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_work_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateWorkOrderRequest _$CreateWorkOrderRequestFromJson(Map<String, dynamic> json) => _CreateWorkOrderRequest(
  voucherDetailId: (json['voucherDetailId'] as num).toInt(),
  upstreamWorkOrderId: (json['upstreamWorkOrderId'] as num?)?.toInt(),
  sortingMethod: json['sortingMethod'] == null
      ? null
      : CreateWorkOrderRequestSortingMethod.fromJson(json['sortingMethod'] as String),
);

Map<String, dynamic> _$CreateWorkOrderRequestToJson(_CreateWorkOrderRequest instance) => <String, dynamic>{
  'voucherDetailId': instance.voucherDetailId,
  'upstreamWorkOrderId': instance.upstreamWorkOrderId,
  'sortingMethod': _$CreateWorkOrderRequestSortingMethodEnumMap[instance.sortingMethod],
};

const _$CreateWorkOrderRequestSortingMethodEnumMap = {
  CreateWorkOrderRequestSortingMethod.labelingAndSorting: 'labeling_and_sorting',
  CreateWorkOrderRequestSortingMethod.containerSorting: 'container_sorting',
  CreateWorkOrderRequestSortingMethod.$unknown: r'$unknown',
};
