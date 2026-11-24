// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_work_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateWorkOrderRequest _$CreateWorkOrderRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['upstreamWorkOrderId', 'voucherDetailId', 'sortingMethod'],
    requiredKeys: const ['voucherDetailId'],
    disallowNullValues: const ['voucherDetailId', 'sortingMethod'],
  );
  return CreateWorkOrderRequest(
    upstreamWorkOrderId: CreateWorkOrderRequest._read_upstreamWorkOrderId(json['upstreamWorkOrderId']),
    voucherDetailId: CreateWorkOrderRequest._read_voucherDetailId(json['voucherDetailId']),
    sortingMethod: CreateWorkOrderRequest._read_sortingMethod(json['sortingMethod']),
  );
}

Map<String, dynamic> _$CreateWorkOrderRequestToJson(CreateWorkOrderRequest instance) => <String, dynamic>{
  'upstreamWorkOrderId': ?CreateWorkOrderRequest._write_upstreamWorkOrderId(instance.upstreamWorkOrderId),
  'voucherDetailId': ?CreateWorkOrderRequest._write_voucherDetailId(instance.voucherDetailId),
  'sortingMethod': ?CreateWorkOrderRequest._write_sortingMethod(instance.sortingMethod),
};
