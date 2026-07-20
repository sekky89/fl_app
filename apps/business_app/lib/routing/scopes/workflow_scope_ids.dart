/// Identifies one entry into a business workflow.
final class FlowInstanceId {
  const FlowInstanceId(this.value) : assert(value != '');

  final String value;

  @override
  bool operator ==(Object other) => other is FlowInstanceId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'FlowInstanceId($value)';
}

/// Identifies one page instance inside a business workflow.
final class PageInstanceId {
  const PageInstanceId({required this.flowInstanceId, required this.value}) : assert(value != '');

  final FlowInstanceId flowInstanceId;
  final String value;

  @override
  bool operator ==(Object other) =>
      other is PageInstanceId && other.flowInstanceId == flowInstanceId && other.value == value;

  @override
  int get hashCode => Object.hash(flowInstanceId, value);

  @override
  String toString() => 'PageInstanceId(${flowInstanceId.value}/$value)';
}
