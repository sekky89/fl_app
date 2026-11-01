import 'package:fl_app/domain/session/business_screen_id.dart';

/// Validates the same scalar input contract for direct entry and navigation.
void validateBusinessRouteParameters(String screenId, Uri uri, {Map<String, String> pathParameters = const {}}) {
  final parameters = BusinessRouteParameters(uri, pathParameters);
  final fields = switch (screenId) {
    BusinessScreenIds.receivingItem ||
    BusinessScreenIds.pickingOffice ||
    BusinessScreenIds.labelingItem ||
    BusinessScreenIds.sortingItem ||
    BusinessScreenIds.shippingDestination => ['partnerId'],
    BusinessScreenIds.receivingWork ||
    BusinessScreenIds.labelingPrint ||
    BusinessScreenIds.sortingDestination => ['partnerId', 'candidateId'],
    BusinessScreenIds.putawayLocation => ['candidateId'],
    BusinessScreenIds.putawayWork => ['candidateId', 'sourceLocationId', 'destinationLocationId'],
    BusinessScreenIds.pickingItem => ['partnerId', 'officeId'],
    BusinessScreenIds.pickingWork => ['partnerId', 'officeId', 'candidateId'],
    BusinessScreenIds.sortingWork => ['partnerId', 'candidateId', 'destinationOfficeId'],
    BusinessScreenIds.shippingInspection => ['partnerId', 'destinationOfficeId'],
    BusinessScreenIds.stockEdit => ['ownerOrgId', 'stockId'],
    BusinessScreenIds.stockReservations => ['ownerOrgId'],
    BusinessScreenIds.stockCounts => ['ownerOrgId', 'stockId?', 'countId?'],
    BusinessScreenIds.importsSettings => ['partnerId', 'officeId?'],
    BusinessScreenIds.importsUpload => ['partnerId', 'settingId', 'officeId?'],
    _ => <String>[],
  };
  for (final field in fields) {
    if (field.endsWith('?')) {
      parameters.optionalId(field.substring(0, field.length - 1));
    } else {
      parameters.requiredId(field);
    }
  }
  if (screenId == BusinessScreenIds.sortingWork) parameters.requiredFlag('containerSorting');
}

/// Router-side decoding; feature ViewModels receive only typed values.
final class BusinessRouteParameters {
  /// Captures decoded route values without carrying domain objects.
  const BusinessRouteParameters(this.uri, this.pathParameters);

  /// Requested location, including repeated query values for validation.
  final Uri uri;

  /// Named path values decoded by the router.
  final Map<String, String> pathParameters;

  /// Requires a positive identifier within the JSON interoperable integer range.
  int requiredId(String name) {
    final value = optionalId(name);
    if (value == null) throw FormatException('Missing route identifier: $name');
    return value;
  }

  /// Decodes an optional identifier and rejects duplicate or conflicting values.
  int? optionalId(String name) {
    final value = _scalar(name);
    if (value == null) return null;
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(value)) throw FormatException('Invalid route identifier: $name');
    final id = int.tryParse(value);
    if (id == null || id > 9007199254740991) throw FormatException('Invalid route identifier: $name');
    return id;
  }

  /// Decodes an explicit boolean condition, without truthy string coercion.
  bool requiredFlag(String name) => switch (_scalar(name)) {
    'true' => true,
    'false' => false,
    _ => throw FormatException('Invalid route condition: $name'),
  };

  String? _scalar(String name) {
    final query = uri.queryParametersAll[name];
    if (query != null && query.length != 1) throw FormatException('Repeated route parameter: $name');
    if (pathParameters[name] case final path? when query != null && path != query.single) {
      throw FormatException('Conflicting route parameter: $name');
    }
    return pathParameters[name] ?? query?.single;
  }
}
