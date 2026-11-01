# Application architecture diagnostics

Official Dart analysis-server plugin. The application explicitly enables four lint rules in its plugin configuration. Any finding fails the repository quality gate:

- `no_riverpod_import_in_model`: domain/infrastructure imports, including conditional imports, cannot reference `riverpod`, `flutter_riverpod`, or `riverpod_annotation`.
- `no_provider_container_in_production`: resolved Riverpod `ProviderContainer` construction is allowed only in bootstrap.
- `no_mutable_field_in_repository`: fields of classes whose own or inherited interface name ends in `Repository` must be final. Public, uninitialized, multiple declarations, and shared static mutable fields are checked; const/static final remain allowed.
- `no_direct_repository_provider_read_in_screen`: resolved Riverpod reads, watches and listens in Widgets/States or through WidgetRef cannot consume a Repository provider or call a Repository directly. ViewModels and responsibility-specific Stores may use Repository interfaces through Ref. A flow directory does not exempt a Widget. Provider names do not determine the result; asynchronous values and selection projections are inspected.

Only handwritten production lib sources are checked. Tests, generated folders, generated suffixes, generated localization files, and files with a generated-code header are excluded. Same-name local container/Ref classes are not Riverpod.

The independent package pins analysis_server_plugin 0.3.26 and analyzer 14.7.0, with its own dependency lockfile, avoiding application dependency coupling. Run the repository mise architecture tasks; the test task exercises real resolved diagnostics with analyzer_testing.

When an intentional exception is necessary, use the plugin-namespaced ignore (for example `// ignore: architecture_lints/no_mutable_field_in_repository`) with a preceding reason. Do not suppress an entire rule to accommodate mutable business state. No automatic fix is provided: moving ownership or dependencies requires semantic judgment.
