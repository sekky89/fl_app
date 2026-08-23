# Design System Catalog

Design System component Use Cases and the only executable Widgetbook live in
`apps/app_widgetbook`. This production package has no Widgetbook runtime,
annotation, generator, generated navigation tree, or executable entrypoint.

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
