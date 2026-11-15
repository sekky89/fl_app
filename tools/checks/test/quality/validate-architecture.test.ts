import { expect, test } from "bun:test";
import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import {
  APPLICATION_LAYER_DEPENDENCIES,
  dartPackageDirectives,
  REQUIRED_DIRECTORIES,
  REQUIRED_FILES,
  REQUIRED_FIXED_ROUTE_TYPES,
  validateAdrs,
  validateSemanticIds,
  validateStateOwnerPlacement,
  validateCodeGeneration,
  validateDesignSystemCatalog,
  validateImportBoundaries,
  validateStructure,
  validateUiPrimitives,
  validateWorkspace,
} from "../../src/quality/validate-architecture";

const write = (root: string, path: string, content = ""): void => {
  const destination = join(root, path);
  mkdirSync(dirname(destination), { recursive: true });
  writeFileSync(destination, content, "utf8");
};

const withRoot = (assertions: (root: string) => void): void => {
  const root = mkdtempSync(join(tmpdir(), "validate-architecture-"));
  try {
    assertions(root);
  } finally {
    rmSync(root, { force: true, recursive: true });
  }
};

const createAppStructure = (root: string): string => {
  const appLib = join(root, "lib");
  [...REQUIRED_FILES].forEach((path) => {
    write(appLib, path);
  });
  [...REQUIRED_DIRECTORIES].forEach((path) => {
    mkdirSync(join(appLib, path), { recursive: true });
  });
  return appLib;
};

const createFixedRouting = (appLib: string): void => {
  const routes = [...REQUIRED_FIXED_ROUTE_TYPES]
    .sort()
    .map((route) => `@TypedGoRoute<${route}>(path: '/${route}')\nclass ${route} {}`)
    .join("\n");
  write(appLib, "routing/fixed_routes.dart", `part 'fixed_routes.g.dart';\n${routes}\n`);
  write(appLib, "routing/fixed_routes.g.dart", "// generated\n");
  write(appLib, "routing/app_router.dart", "final router = GoRouter.routingConfig(routes: [...$appRoutes]);\n");
};

const createWorkspace = (root: string): void => {
  write(root, "pubspec.yaml", "name: root_app\nworkspace:\n  - packages/api_client\n  - packages/design_system\n");
  write(root, "packages/api_client/pubspec.yaml", "name: api_client\nresolution: workspace\n");
  write(root, "packages/design_system/pubspec.yaml", "name: design_system\nresolution: workspace\n");
  write(root, "mise.toml", "[tasks.test]\nrun = []\n");
};

const createCatalog = (root: string): void => {
  write(
    root,
    "packages/design_system/pubspec.yaml",
    "name: design_system\nresolution: workspace\ndependencies:\n  flutter: any\n",
  );
  write(root, "packages/design_system/lib/design_system.dart", "export 'src/widgets/example.dart' show Example;\n");
  write(
    root,
    "packages/design_system/lib/src/widgets/example.dart",
    "@widgetbook.UseCase(name: 'Default', type: Example)\nWidget preview(context) => Example();\n" +
      "class Example extends StatelessWidget {}\n",
  );
};

test("Dart directive scanner ignores comments and strings, including nested block comments", () => {
  const source = [
    "// import 'package:ignored/line.dart';",
    "/* import 'package:ignored/block.dart'; /* export 'package:ignored/nested.dart'; */ */",
    `const text = "import 'package:ignored/string.dart';";`,
    "import 'package:allowed/real.dart';",
    'export "package:second/public.dart";',
  ].join("\n");

  expect(dartPackageDirectives(source)).toEqual([
    ["allowed", "real.dart"],
    ["second", "public.dart"],
  ]);
});

test("structure validator accepts the contract and reports missing or unowned paths", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    expect(validateStructure(appLib)).toEqual([]);

    mkdirSync(join(appLib, "application"));
    mkdirSync(join(appLib, "providers"));
    rmSync(join(appLib, "app/bootstrap.dart"));
    expect(validateStructure(appLib)).toEqual(
      expect.arrayContaining([
        "lib/application: top-level directory is not part of the agreed structure",
        "lib/providers: top-level directory is not part of the agreed structure",
        "lib/app/bootstrap.dart: required architecture file is missing",
      ]),
    );
  }));

test("import boundaries reject layer, cross-feature, and production Widgetbook imports", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    write(appLib, "infrastructure/sample/repository.dart", "import 'package:fl_app/app/providers/repository.dart';\n");
    write(appLib, "app/session/controller.dart", "import 'package:fl_app/routing/business_screen_registry.dart';\n");
    write(appLib, "ui/sample/page.dart", "import 'package:fl_app/ui/workflow/page.dart';\n");
    write(appLib, "ui/menu/page.dart", "import 'package:fl_app/infrastructure/session/repository.dart';\n");
    write(
      appLib,
      "ui/splash/page.dart",
      "import 'package:widgetbook/widgetbook.dart';\n" +
        "import 'package:design_system/widgetbook_catalog.dart';\n" +
        "// import 'package:widgetbook_annotation/widgetbook_annotation.dart';\n",
    );

    const errors = validateImportBoundaries(appLib);
    expect(errors).toHaveLength(6);
    expect(errors).toEqual(
      expect.arrayContaining([
        expect.stringContaining("dependency graph forbids infrastructure -> app"),
        expect.stringContaining("app state owners must not depend on routing"),
        expect.stringContaining("must not import feature workflow"),
        expect.stringContaining("dependency graph forbids ui -> infrastructure"),
        "ui/splash/page.dart: application must not import package:widgetbook/widgetbook.dart",
        "ui/splash/page.dart: application must not import package:design_system/widgetbook_catalog.dart",
      ]),
    );
  }));

test("import boundaries resolve relative directives and ignore relative-looking text", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    write(
      appLib,
      "domain/value.dart",
      [
        "import '../infrastructure/sample/repository.dart';",
        `const ignored = "import '../ui/menu/page.dart';";`,
        "// import '../ui/menu/page.dart';",
      ].join("\n"),
    );
    write(appLib, "ui/sample/page.dart", "import '../../infrastructure/sample/repository.dart';\n");

    expect(validateImportBoundaries(appLib)).toEqual([
      "domain/value.dart: dependency graph forbids domain -> infrastructure (infrastructure/sample/repository.dart)",
      "ui/sample/page.dart: dependency graph forbids ui -> infrastructure (infrastructure/sample/repository.dart)",
    ]);
  }));

test("application imports follow the declared layer dependency graph", () =>
  withRoot((root) => {
    const sourcePaths = new Map([
      ["app", "app/composition/graph_probe.dart"],
      ["infrastructure", "infrastructure/graph_probe.dart"],
      ["domain", "domain/graph_probe.dart"],
      ["l10n", "l10n/graph_probe.dart"],
      ["main.dart", "main.dart"],
      ["routing", "routing/graph_probe.dart"],
      ["ui", "ui/core/graph_probe.dart"],
      ["utility.dart", "utility.dart"],
    ]);
    const targetPaths = new Map(
      [...sourcePaths].map(([layer, path]) => [layer, path.endsWith(".dart") ? path : `${path}/target.dart`]),
    );
    const appLib = createAppStructure(root);
    const expectedForbidden: string[] = [];

    for (const [sourceLayer, sourcePath] of sourcePaths) {
      const imports: string[] = [];
      for (const [targetLayer, targetPath] of targetPaths) {
        if (sourceLayer === targetLayer) continue;
        imports.push(`import 'package:fl_app/${targetPath}';`);
        if (!APPLICATION_LAYER_DEPENDENCIES.get(sourceLayer)?.has(targetLayer)) {
          expectedForbidden.push(
            `${sourcePath}: dependency graph forbids ${sourceLayer} -> ${targetLayer} (${targetPath})`,
          );
        }
      }
      write(appLib, sourcePath, imports.join("\n"));
    }

    const actual = validateImportBoundaries(appLib);
    expect(actual).toHaveLength(expectedForbidden.length);
    expect(new Set(actual)).toEqual(new Set(expectedForbidden));
  }));

test("workspace validator accepts declared packages without owned tests or generation", () =>
  withRoot((root) => {
    createWorkspace(root);
    expect(validateWorkspace(root)).toEqual([]);
  }));

test("workspace validator accepts Very Good CLI test tasks", () =>
  withRoot((root) => {
    createWorkspace(root);
    write(root, "test/app_test.dart", "void main() {}\n");
    write(root, "packages/api_client/test/client_test.dart", "void main() {}\n");
    write(
      root,
      "mise.toml",
      '[tasks.test]\nrun = ["mise run test:app", "mise run test:api-client"]\n' +
        '[tasks."test:app"]\ndir = "{{config_root}}"\nrun = "dart pub global run very_good_cli:very_good test"\n' +
        '[tasks."test:api-client"]\ndir = "{{config_root}}/packages/api_client"\n' +
        'run = "dart pub global run very_good_cli:very_good dart test"\n',
    );
    expect(validateWorkspace(root)).toEqual([]);
  }));

test("workspace validator reports discovered packages and unowned tests", () =>
  withRoot((root) => {
    createWorkspace(root);
    write(root, "packages/forgotten/pubspec.yaml", "name: forgotten\nresolution: workspace\n");
    write(root, "packages/api_client/test/client_test.dart", "void main() {}\n");

    expect(validateWorkspace(root)).toEqual(
      expect.arrayContaining([
        "pubspec.yaml: discovered Dart package packages/forgotten is missing from workspace",
        "mise.toml: workspace member packages/api_client has tests but no owning test task",
      ]),
    );
  }));

test("workspace validator requires build_runner generation and check ownership", () =>
  withRoot((root) => {
    createWorkspace(root);
    write(
      root,
      "packages/api_client/pubspec.yaml",
      "name: api_client\nresolution: workspace\ndev_dependencies:\n  build_runner: any\n",
    );
    expect(validateWorkspace(root)).toEqual(
      expect.arrayContaining([
        "mise.toml: build_runner workspace member packages/api_client has no owning generation task",
        "mise.toml: build_runner workspace member packages/api_client has no owning generation check task",
      ]),
    );

    write(
      root,
      "mise.toml",
      '[tasks."api:generate"]\nrun = "dart run build_runner build packages/api_client"\n' +
        '[tasks."api:generate:check"]\ndir = "{{config_root}}/tools/checks"\nrun = "bun run src/check.ts"\n' +
        "[tasks.test]\nrun = []\n",
    );
    write(root, "tools/checks/src/check.ts", 'const packagePath = "packages/api_client";\n');
    expect(validateWorkspace(root)).toEqual([]);
  }));

test("design-system accepts production-only dependencies without Widgetbook", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    expect(validateDesignSystemCatalog(root)).toEqual([]);
  }));

test("design-system allows Freezed for immutable value models", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    write(
      root,
      "packages/design_system/pubspec.yaml",
      "name: design_system\nresolution: workspace\ndependencies:\n  flutter: any\n  freezed_annotation: any\n" +
        "dev_dependencies:\n  freezed: any\n",
    );
    write(
      root,
      "packages/design_system/lib/src/automation/value.dart",
      "import 'package:freezed_annotation/freezed_annotation.dart';\n",
    );
    expect(validateDesignSystemCatalog(root)).toEqual([]);
  }));

test("design-system accepts Widgetbook in dev dependencies and colocated owner sources", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    write(
      root,
      "packages/design_system/pubspec.yaml",
      "name: design_system\nresolution: workspace\ndependencies:\n  flutter: any\n  cupertino_ui: any\n  material_ui: any\n" +
        "dev_dependencies:\n" +
        "  build_runner: any\n  very_good_analysis: any\n  flutter_localizations: any\n  flutter_test: any\n" +
        "  widgetbook: any\n  widgetbook_annotation: any\n  widgetbook_generator: any\n",
    );
    write(
      root,
      "packages/design_system/lib/src/widgets/example.dart",
      "import 'package:cupertino_ui/cupertino_ui.dart';\n" +
        "import 'package:design_system/design_system.dart';\n" +
        "import 'package:flutter/widgets.dart';\n" +
        "import 'package:material_ui/material_ui.dart';\n" +
        "import 'package:widgetbook/widgetbook.dart';\n" +
        "import 'package:widgetbook_annotation/widgetbook_annotation.dart';\n" +
        "@widgetbook.UseCase(name: 'Default', type: Example)\nWidget preview(context) => Example();\n",
    );

    expect(validateDesignSystemCatalog(root)).toEqual([]);
  }));

test("design-system catalog rejects business dependencies and visual dependency leaks", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    write(
      root,
      "packages/design_system/pubspec.yaml",
      "name: design_system\nresolution: workspace\ndependencies:\n  flutter: any\n  flutter_riverpod: any\n  widgetbook: any\n",
    );
    write(root, "packages/design_system/lib/business.dart", "import 'package:fl_app/app/app.dart';\n");
    write(
      root,
      "packages/design_system/lib/src/widgets/font_leak.dart",
      "import 'package:google_fonts/google_fonts.dart';\n",
    );
    const errors = validateDesignSystemCatalog(root);
    expect(errors).toEqual(expect.arrayContaining([expect.stringContaining("flutter_riverpod")]));
    expect(errors).toEqual(expect.arrayContaining([expect.stringContaining("package:fl_app/app/app.dart")]));
    expect(errors).toEqual(expect.arrayContaining([expect.stringContaining("font_leak.dart")]));
  }));

test("design-system public exports need show lists", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    write(root, "packages/design_system/lib/design_system.dart", "export 'src/widgets/example.dart';\n");
    write(
      root,
      "packages/design_system/lib/src/widgets/example.dart",
      "@widgetbook.UseCase(name: 'Default', type: NewBanner)\nWidget preview(context) => NewBanner();\n" +
        "class NewBanner extends StatelessWidget {}\n",
    );

    expect(validateDesignSystemCatalog(root)).toEqual(
      expect.arrayContaining([expect.stringContaining("must use an explicit show list")]),
    );
  }));

test("design-system exported widget sources must colocate a Widgetbook UseCase", () =>
  withRoot((root) => {
    createWorkspace(root);
    createCatalog(root);
    write(root, "packages/design_system/lib/design_system.dart", "export 'src/widgets/example.dart' show NewBanner;\n");
    write(root, "packages/design_system/lib/src/widgets/example.dart", "class NewBanner extends StatelessWidget {}\n");

    expect(validateDesignSystemCatalog(root)).toEqual(
      expect.arrayContaining([expect.stringContaining("must colocate a Widgetbook UseCase")]),
    );
  }));

test("UI primitive validator allows Material buttons and rejects raw feedback and navigation", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    write(
      appLib,
      "ui/sample/valid.dart",
      "ds.IconButton(onPressed: null, icon: icon);\nFilledButton(onPressed: null, child: text);\nFilledButton.tonal(onPressed: null, child: text);\nOutlinedButton(onPressed: null, child: text);\nTextButton(onPressed: null, child: text);\n",
    );
    expect(validateUiPrimitives(appLib)).toEqual([]);

    write(
      appLib,
      "ui/sample/invalid.dart",
      "IconButton(onPressed: null, icon: icon);\nshowDialog<bool>(context: context);\ncontext.push('/unsafe');\n",
    );
    const errors = validateUiPrimitives(appLib);
    expect(errors).toHaveLength(3);
    expect(errors).toEqual(expect.arrayContaining([expect.stringContaining("NavigationIntent")]));
  }));

test("automation identifiers must come from the typed catalog", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    write(
      appLib,
      "ui/sample/page.dart",
      "const id = SemanticId('sample.runtime');\nfinal widget = Semantics(identifier: 'sample.raw');\n",
    );
    expect(validateSemanticIds(appLib)).toHaveLength(2);

    write(appLib, "ui/sample/page.dart", "Semantics(identifier: SampleSemanticIds.action.value);\n");
    write(appLib, "ui/core/automation/semantic_ids.dart", "const action = SemanticId('sample.action');\n");
    expect(validateSemanticIds(appLib)).toEqual([]);
  }));

test("UI state owners expose Screen or responsibility ownership in their path", () =>
  withRoot((root) => {
    const annotation = "@riverpod\n";
    const owner = "final class SampleViewModel extends _$SampleViewModel {";
    const close = "}\n";
    const screenSource = `${annotation}${owner}\n  Object build() => Object();\n${close}`;
    const flowSource = `${annotation}final class SampleFlowStore extends _$SampleFlowStore {\n  Object build() => Object();\n${close}`;
    const invalidFlowSource = `${annotation}${owner}\n  Object build(String flowId) => Object();\n${close}`;
    const appLib = createAppStructure(root);

    write(appLib, "ui/sample/screens/counting/sample_screen_controller.dart", screenSource);
    write(appLib, "ui/sample/flow/sample_flow_view_model.dart", flowSource);
    write(appLib, "ui/sample/stores/preload/preload_store.dart", screenSource);
    expect(validateStateOwnerPlacement(appLib)).toEqual([]);

    write(appLib, "ui/sample/view_models/legacy_view_model.dart", screenSource);
    write(appLib, "ui/sample/flow/invalid_flow_view_model.dart", invalidFlowSource);
    expect(validateStateOwnerPlacement(appLib)).toEqual(
      expect.arrayContaining([
        expect.stringContaining("must use a parameterless build"),
        expect.stringContaining(
          "must be placed under screens/<screen>, stores/<responsibility>, flow (migration), or ui/core",
        ),
      ]),
    );
  }));

test("flow owners auto-dispose while unrelated dependency providers may stay alive", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    const source = "final class SampleFlowStore extends _$SampleFlowStore { Object build() => Object(); }\n";
    const path = "ui/sample/flow/sample_flow_store.dart";
    write(appLib, path, `@Riverpod(keepAlive: true)\n${source}`);
    expect(validateStateOwnerPlacement(appLib)).toEqual([expect.stringContaining("must auto-dispose")]);
    write(
      appLib,
      path,
      `@Riverpod(keepAlive: true)\nObject operationIdFactory(Ref ref) => Object();\n@riverpod\n${source}`,
    );
    expect(validateStateOwnerPlacement(appLib)).toEqual([]);
  }));

test("responsibility Stores require a named ownership directory and auto-dispose", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    const source = "final class LoadStore extends _$LoadStore { Object build(int targetId) => Object(); }\n";
    write(appLib, "ui/sample/stores/load/load_store.dart", `@riverpod\n${source}`);
    expect(validateStateOwnerPlacement(appLib)).toEqual([]);
    write(appLib, "ui/sample/stores/load/load_store.dart", `@Riverpod(keepAlive: true)\n${source}`);
    expect(validateStateOwnerPlacement(appLib)).toEqual([expect.stringContaining("must auto-dispose")]);
    write(appLib, "ui/sample/stores/load/load_store.dart", `@riverpod\n${source}`);
    write(appLib, "ui/sample/stores/misplaced_store.dart", `@riverpod\n${source}`);
    expect(validateStateOwnerPlacement(appLib)).toEqual([expect.stringContaining("stores/<responsibility>")]);
  }));

test("code generation validator rejects handwritten providers, states, and missing generated outputs", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    createFixedRouting(appLib);
    write(
      appLib,
      "ui/sample/view_models/sample_view_model.dart",
      "final sampleProvider = NotifierProvider(SampleViewModel.new);\nclass SampleViewModel {}\nclass SampleState {}\n",
    );
    const handwrittenErrors = validateCodeGeneration(appLib);
    expect(handwrittenErrors).toEqual(
      expect.arrayContaining([
        expect.stringContaining("handwritten Riverpod provider"),
        expect.stringContaining("must use @riverpod"),
        expect.stringContaining("must use @freezed"),
      ]),
    );

    write(
      appLib,
      "ui/sample/view_models/sample_view_model.dart",
      "part 'sample_view_model.g.dart';\npart 'sample_view_model.freezed.dart';\n@freezed\nclass SampleState {}\n@riverpod\nclass SampleViewModel extends _$SampleViewModel {}\n",
    );
    const generatedErrors = validateCodeGeneration(appLib);
    expect(generatedErrors).toEqual(
      expect.arrayContaining([
        expect.stringContaining("generated Riverpod output"),
        expect.stringContaining("generated Freezed output"),
      ]),
    );
  }));

test("fixed routes must use generated route types and runtime RoutingConfig", () =>
  withRoot((root) => {
    const appLib = createAppStructure(root);
    expect(validateCodeGeneration(appLib)).toEqual([
      expect.stringContaining("fixed application routes must use go_router_builder"),
    ]);

    createFixedRouting(appLib);
    expect(validateCodeGeneration(appLib)).toEqual([]);
  }));

test("ADR validator accepts the template and sections, then reports misplaced ADRs", () =>
  withRoot((root) => {
    write(root, "docs/adr/template.md", "# ADR NNNN: title\n");
    write(
      root,
      "docs/adr/0001-valid-decision.md",
      "# ADR 0001: Valid decision\n\n- Status: Accepted\n- Date: 2026-07-20\n\n## 文脈\ncontext\n## 決定\ndecision\n## 却下案\nalternative\n## 帰結\nconsequence\n## 検証\nverification\n## 再評価条件\ncondition\n",
    );
    expect(validateAdrs(root)).toEqual([]);

    write(root, "docs/0002-misplaced-decision.md", "# ADR 0002: misplaced\n");
    rmSync(join(root, "docs/adr/template.md"));
    expect(validateAdrs(root)).toEqual(
      expect.arrayContaining([
        "docs/adr/template.md: ADR template is missing",
        "docs/0002-misplaced-decision.md: numbered ADRs must be placed in docs/adr",
      ]),
    );
  }));
