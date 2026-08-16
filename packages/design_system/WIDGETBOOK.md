# Design System Catalog

Developer-facing Widgetbook integrated with the shared `design_system` package.

```bash
mise run widgetbook
```

Open the localhost URL printed by Flutter in any compatible browser. The task
uses Flutter's `web-server` device and does not require Google Chrome.

Public StatelessWidgets under `lib/src/widgets` are discovered automatically.
The generated catalog entrypoint is not imported by the package's production
API, so release builds can tree-shake it as unreachable code. Business
application providers, repositories, routes, and external services do not
belong here.

The integrated catalog may use Flutter's official localization delegates.
Production visual foundations may use the declared font package, while catalog
localization imports remain confined to catalog sources and catalog tests.
