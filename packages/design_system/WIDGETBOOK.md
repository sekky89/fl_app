# Design System Catalog

Design System component, foundation, and specimen Use Cases are colocated in
their owning source files. Widgetbook runtime, annotations, and generation
are dev-only dependencies. The generated fragment is exposed only through the
dedicated `widgetbook_catalog.dart` entrypoint, not the normal
`design_system.dart` production API. The only executable Widgetbook remains in
`apps/widgetbook`, which composes this fragment with application Screen Use
Cases.

```bash
mise run widgetbook
```

Open the localhost URL printed by Flutter in any compatible browser. The task
uses Flutter's `web-server` device and does not require Google Chrome.

The catalog app consumes the production API. A small `catalog_specimens.dart`
entrypoint exposes only Widgetbook-independent visual specimens that are too
large to duplicate. Business application providers, repositories, routes, and
external services do not belong here.

The integrated catalog may use Flutter's official localization delegates.
Production visual foundations may use the declared font package, while catalog
localization imports remain confined to catalog sources and catalog tests.
