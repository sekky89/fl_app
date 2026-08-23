// Dev-only catalog source; the production entrypoint never exports this file.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Generation anchor for the Design System fragment composed by `apps/widgetbook`.
///
/// The only executable Widgetbook entrypoint remains in the catalog app.
@widgetbook.App()
abstract final class DesignSystemCatalogFragment {}
