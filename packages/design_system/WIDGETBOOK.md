# Design System Catalog

Design System component Use Cases remain colocated with their owning Widget
sources in this package so additions cannot be omitted silently. The only
executable Widgetbook main lives in `apps/app_widgetbook` and composes this
package's generated navigation tree from `lib/catalog.dart` with app Screen
Use Cases. This package has no executable Widgetbook entrypoint.

```bash
mise run widgetbook
```

Open the localhost URL printed by Flutter in any compatible browser. The task
uses Flutter's `web-server` device and does not require Google Chrome.

Public StatelessWidgets under `lib/src/widgets` are discovered automatically.
The generated catalog library is not imported by the package's production API.
Business
application providers, repositories, routes, and external services do not
belong here.

The integrated catalog may use Flutter's official localization delegates.
Production visual foundations may use the declared font package, while catalog
localization imports remain confined to catalog sources and catalog tests.
