/// Stable identifiers for the independently implemented workflow screens.
abstract final class BusinessScreenIds {
  /// Registered receiving partner screen.
  static const receivingPartner = 'receiving_partner';

  /// Registered receiving item screen.
  static const receivingItem = 'receiving_item';

  /// Registered receiving work screen.
  static const receivingWork = 'receiving_work';

  /// Registered putaway item screen.
  static const putawayItem = 'putaway_item';

  /// Registered putaway location screen.
  static const putawayLocation = 'putaway_location';

  /// Registered putaway work screen.
  static const putawayWork = 'putaway_work';

  /// Registered picking partner screen.
  static const pickingPartner = 'picking_partner';

  /// Registered picking office screen.
  static const pickingOffice = 'picking_office';

  /// Registered picking item screen.
  static const pickingItem = 'picking_item';

  /// Registered picking work screen.
  static const pickingWork = 'picking_work';

  /// Registered labeling partner screen.
  static const labelingPartner = 'labeling_partner';

  /// Registered labeling item screen.
  static const labelingItem = 'labeling_item';

  /// Registered labeling print screen.
  static const labelingPrint = 'labeling_print';

  /// Registered sorting partner screen.
  static const sortingPartner = 'sorting_partner';

  /// Registered sorting item screen.
  static const sortingItem = 'sorting_item';

  /// Registered sorting destination screen.
  static const sortingDestination = 'sorting_destination';

  /// Registered sorting work screen.
  static const sortingWork = 'sorting_work';

  /// Registered shipping partner screen.
  static const shippingPartner = 'shipping_partner';

  /// Registered shipping destination screen.
  static const shippingDestination = 'shipping_destination';

  /// Registered shipping inspection screen.
  static const shippingInspection = 'shipping_inspection';

  /// Registered stock overview screen.
  static const stockOverview = 'stock_overview';

  /// Registered stock edit screen.
  static const stockEdit = 'stock_edit';

  /// Registered stock reservations screen.
  static const stockReservations = 'stock_reservations';

  /// Registered stock counts screen.
  static const stockCounts = 'stock_counts';

  /// Registered imports scope screen.
  static const importsScope = 'imports_scope';

  /// Registered imports settings screen.
  static const importsSettings = 'imports_settings';

  /// Registered imports upload screen.
  static const importsUpload = 'imports_upload';

  /// Code-owned stage sequence and parent relation for each independent feature.
  static const workflowStages = <String, List<({String stepId, String screenId, String? parentStepId})>>{
    'receiving': [
      (stepId: 'partner', screenId: receivingPartner, parentStepId: null),
      (stepId: 'item', screenId: receivingItem, parentStepId: 'partner'),
      (stepId: 'work', screenId: receivingWork, parentStepId: 'item'),
    ],
    'putaway': [
      (stepId: 'item', screenId: putawayItem, parentStepId: null),
      (stepId: 'location', screenId: putawayLocation, parentStepId: 'item'),
      (stepId: 'work', screenId: putawayWork, parentStepId: 'location'),
    ],
    'picking': [
      (stepId: 'partner', screenId: pickingPartner, parentStepId: null),
      (stepId: 'office', screenId: pickingOffice, parentStepId: 'partner'),
      (stepId: 'item', screenId: pickingItem, parentStepId: 'office'),
      (stepId: 'work', screenId: pickingWork, parentStepId: 'item'),
    ],
    'labeling': [
      (stepId: 'partner', screenId: labelingPartner, parentStepId: null),
      (stepId: 'item', screenId: labelingItem, parentStepId: 'partner'),
      (stepId: 'print', screenId: labelingPrint, parentStepId: 'item'),
    ],
    'sorting': [
      (stepId: 'partner', screenId: sortingPartner, parentStepId: null),
      (stepId: 'item', screenId: sortingItem, parentStepId: 'partner'),
      (stepId: 'destination', screenId: sortingDestination, parentStepId: 'item'),
      (stepId: 'work', screenId: sortingWork, parentStepId: 'destination'),
    ],
    'shipping': [
      (stepId: 'partner', screenId: shippingPartner, parentStepId: null),
      (stepId: 'destination', screenId: shippingDestination, parentStepId: 'partner'),
      (stepId: 'inspection', screenId: shippingInspection, parentStepId: 'destination'),
    ],
    'stock': [
      (stepId: 'overview', screenId: stockOverview, parentStepId: null),
      (stepId: 'edit', screenId: stockEdit, parentStepId: 'overview'),
      (stepId: 'reservations', screenId: stockReservations, parentStepId: 'overview'),
      (stepId: 'counts', screenId: stockCounts, parentStepId: 'overview'),
    ],
    'imports': [
      (stepId: 'scope', screenId: importsScope, parentStepId: null),
      (stepId: 'settings', screenId: importsSettings, parentStepId: 'scope'),
      (stepId: 'upload', screenId: importsUpload, parentStepId: 'settings'),
    ],
  };

  /// Screen identities registered for each workflow.
  static Map<String, List<String>> get workflowScreens => {
    for (final entry in workflowStages.entries) entry.key: [for (final stage in entry.value) stage.screenId],
  };

  /// All code-registered business screen identities.
  static Set<String> get all => workflowScreens.values.expand((screens) => screens).toSet();

  /// Each screen belongs to one independently owned business flow.
  static Map<String, Set<String>> get supportedWorkflows => {
    for (final entry in workflowScreens.entries)
      for (final screen in entry.value) screen: {entry.key},
  };
}
