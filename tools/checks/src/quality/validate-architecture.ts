import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { dirname, extname, join, relative, resolve, sep } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import fg from "fast-glob";
import { parse as parseToml } from "smol-toml";
import { parse as parseYaml } from "yaml";

export const REPOSITORY_ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "../../../..");
export const DESIGN_SYSTEM = "packages/design_system";
export const ALLOWED_LIB_DIRECTORIES = new Set([
  "app",
  "bootstrap",
  "config",
  "data",
  "domain",
  "l10n",
  "measurement",
  "routing",
  "ui",
  "usecase",
]);
export const REQUIRED_FILES = new Set([
  "app/app.dart",
  "bootstrap/platform_app_config_loader.dart",
  "bootstrap/bootstrap.dart",
  "measurement_main.dart",
  "ui/core/automation/semantic_ids.dart",
]);
export const REQUIRED_DIRECTORIES = new Set(["ui/core/ui", "ui/login", "ui/menu", "ui/splash"]);
export const REQUIRED_FIXED_ROUTE_TYPES = new Set([
  "SplashRoute",
  "LoginRoute",
  "SessionLoadingRoute",
  "ConfigurationErrorRoute",
  "MenuRoute",
]);

const APP_FORBIDDEN_PACKAGE_IMPORTS = new Set(["widgetbook", "widgetbook_annotation", "widgetbook_generator"]);
const APP_FORBIDDEN_PACKAGE_DIRECTIVES = new Set(["design_system/widgetbook_catalog.dart"]);
const APP_STATE_OWNER_DIRECTORIES = new Set(["devtools", "filter", "locale", "outbox", "session", "startup"]);
export const APPLICATION_LAYER_DEPENDENCIES = new Map<string, ReadonlySet<string>>([
  ["app", new Set(["config", "data", "domain", "l10n", "routing", "ui", "usecase"])],
  ["bootstrap", new Set(["app", "config", "data", "domain", "ui"])],
  ["config", new Set()],
  ["data", new Set(["domain"])],
  ["domain", new Set()],
  ["l10n", new Set()],
  ["main.dart", new Set(["bootstrap"])],
  ["measurement", new Set(["data", "domain"])],
  ["measurement_main.dart", new Set(["measurement"])],
  ["routing", new Set(["app", "domain", "l10n", "ui"])],
  ["ui", new Set(["app", "domain", "l10n", "routing", "usecase"])],
  ["usecase", new Set(["domain"])],
]);
const CATALOG_ALLOWED_DEPENDENCIES = new Set(["flutter"]);
const CATALOG_ALLOWED_PACKAGE_IMPORTS = new Set(["design_system", "flutter"]);
const CATALOG_ALLOWED_COMPONENT_PACKAGE_IMPORTS = new Set([
  ...CATALOG_ALLOWED_PACKAGE_IMPORTS,
  "widgetbook",
  "widgetbook_annotation",
]);
const CATALOG_ALLOWED_FOUNDATION_PACKAGE_IMPORTS = CATALOG_ALLOWED_PACKAGE_IMPORTS;
const CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS = new Set([...CATALOG_ALLOWED_PACKAGE_IMPORTS, "flutter_localizations"]);
const CATALOG_ALLOWED_WIDGETBOOK_PACKAGE_IMPORTS = new Set([
  ...CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS,
  "widgetbook",
  "widgetbook_annotation",
]);
const CATALOG_ALLOWED_TEST_PACKAGE_IMPORTS = new Set([...CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS, "flutter_test"]);
const CATALOG_ALLOWED_DEV_DEPENDENCIES = new Set([
  "build_runner",
  "flutter_lints",
  "flutter_localizations",
  "flutter_test",
  "widgetbook",
  "widgetbook_annotation",
  "widgetbook_generator",
]);
const RAW_UI_PRIMITIVES = new Map<RegExp, string>([
  [/(?<![A-Za-z0-9_])(?<!ds\.)IconButton\(/, "ds.IconButton"],
  [/(?<![A-Za-z0-9_])showDialog</, "ds.showConfirmDialog or a typed UiEffect handler"],
  [/(?<![A-Za-z0-9_])showModalBottomSheet</, "ds.showBottomSheet or a typed UiEffect handler"],
  [/ScaffoldMessenger\.of\(/, "ds.showSnackbar or a typed UiEffect handler"],
  [
    /\bcontext\.(?:go|goNamed|push|pushNamed|pop)\(/,
    "a typed NavigationIntent handled by routing/navigation_intent_executor.dart",
  ],
  [/\bGoRouter\.of\(/, "a typed NavigationIntent handled by routing/navigation_intent_executor.dart"],
]);
const DIRECT_PROVIDER_CONSTRUCTOR =
  /(?<![A-Za-z0-9_])(?:Provider|FutureProvider|StreamProvider|NotifierProvider|AsyncNotifierProvider|StateNotifierProvider)(?:\s*<|\s*\(|\.)/;
const RIVERPOD_ANNOTATION = /@(?:riverpod|Riverpod(?:\([^\n]*\))?)/;
const PROVIDER_OWNER_CLASS = /\bclass\s+(_?[A-Za-z0-9_]*(?:ViewModel|Controller))\b/g;
const VIEW_MODEL_STATE_CLASS = /\bclass\s+([A-Z][A-Za-z0-9_]*State)\b/g;
const SEALED_STATE_CLASS = /\bsealed\s+class\s+([A-Z][A-Za-z0-9_]*State)\b/g;
const FREEZED_STATE_CLASS = /@freezed\s+(?:(?:sealed|abstract|final)\s+)*class\s+([A-Za-z0-9_]+State)\b/gm;
const SEMANTIC_ID_CATALOG = "ui/core/automation/semantic_ids.dart";
const ADR_FILE_NAME = /^(\d{4})-[a-z0-9]+(?:-[a-z0-9]+)*\.md$/;
const ADR_REQUIRED_HEADINGS = [
  ["## 背景", "## 文脈"],
  ["## 決定"],
  ["## 却下案"],
  ["## 影響", "## 帰結"],
  ["## 検証方法", "## 検証"],
  ["## 再評価条件"],
] as const;

type UnknownRecord = Record<string, unknown>;

const asRecord = (value: unknown): UnknownRecord =>
  typeof value === "object" && value !== null && !Array.isArray(value) ? (value as UnknownRecord) : {};

const posixRelative = (from: string, to: string): string => relative(from, to).split(sep).join("/");

const sortedDifference = (left: ReadonlySet<string>, right: ReadonlySet<string>): string[] =>
  [...left].filter((value) => !right.has(value)).sort();

const dartFiles = (root: string): string[] =>
  existsSync(root) ? fg.sync("**/*.dart", { absolute: true, cwd: root, onlyFiles: true }).sort() : [];

const directMatches = (source: string, pattern: RegExp): string[] =>
  [...source.matchAll(pattern)].map((match) => match[1]).filter((value): value is string => value !== undefined);

const isWithin = (path: string, parent: string): boolean => {
  const value = relative(parent, path);
  return value === "" || (!value.startsWith(`..${sep}`) && value !== "..");
};

type ScannerState = Readonly<{ index: number; blockDepth: number; quote?: string }>;

const scanDartDirectiveUris = (content: string, state: ScannerState = { index: 0, blockDepth: 0 }): string[] => {
  const { index, blockDepth, quote } = state;
  if (index >= content.length) return [];
  if (quote !== undefined) {
    const nextIndex = content.startsWith(quote, index)
      ? index + quote.length
      : index + (content[index] === "\\" ? 2 : 1);
    return scanDartDirectiveUris(content, {
      index: nextIndex,
      blockDepth,
      ...(content.startsWith(quote, index) ? {} : { quote }),
    });
  }
  if (blockDepth > 0) {
    const opens = content.startsWith("/*", index);
    const closes = content.startsWith("*/", index);
    return scanDartDirectiveUris(content, {
      index: index + (opens || closes ? 2 : 1),
      blockDepth: blockDepth + (opens ? 1 : closes ? -1 : 0),
    });
  }
  if (content.startsWith("//", index)) {
    const newline = content.indexOf("\n", index + 2);
    return scanDartDirectiveUris(content, { index: newline === -1 ? content.length : newline + 1, blockDepth });
  }
  if (content.startsWith("/*", index)) {
    return scanDartDirectiveUris(content, { index: index + 2, blockDepth: 1 });
  }
  const character = content[index];
  if (character === "'" || character === '"') {
    const quoteDelimiter = content.startsWith(character.repeat(3), index) ? character.repeat(3) : character;
    return scanDartDirectiveUris(content, {
      index: index + quoteDelimiter.length,
      blockDepth,
      quote: quoteDelimiter,
    });
  }
  const directive = /(?:import|export)\s+(['"])([^'"\r\n]+)\1/y;
  directive.lastIndex = index;
  const match = directive.exec(content);
  if (match?.[2] !== undefined) {
    return [match[2], ...scanDartDirectiveUris(content, { index: directive.lastIndex, blockDepth })];
  }
  return scanDartDirectiveUris(content, { index: index + 1, blockDepth });
};

export const dartDirectiveUris = (content: string): string[] => scanDartDirectiveUris(content);

export const dartPackageDirectives = (content: string): Array<[string, string]> =>
  dartDirectiveUris(content).flatMap((uri) => {
    const match = /^package:([^/]+)\/(.+)$/.exec(uri);
    return match?.[1] !== undefined && match[2] !== undefined ? [[match[1], match[2]]] : [];
  });

export const validateStructure = (appLib = join(REPOSITORY_ROOT, "lib")): string[] => {
  const actualDirectories = new Set(
    existsSync(appLib)
      ? readdirSync(appLib, { withFileTypes: true })
          .filter((entry) => entry.isDirectory())
          .map((entry) => entry.name)
      : [],
  );
  return [
    ...sortedDifference(actualDirectories, ALLOWED_LIB_DIRECTORIES).map(
      (unexpected) => `lib/${unexpected}: top-level directory is not part of the agreed structure`,
    ),
    ...[...REQUIRED_FILES]
      .sort()
      .filter((required) => !existsSync(join(appLib, required)))
      .map((required) => `lib/${required}: required architecture file is missing`),
    ...[...REQUIRED_DIRECTORIES]
      .sort()
      .filter((required) => !existsSync(join(appLib, required)) || !statSync(join(appLib, required)).isDirectory())
      .map((required) => `lib/${required}: required architecture directory is missing`),
  ];
};

export const validateImportBoundaries = (appLib = join(REPOSITORY_ROOT, "lib")): string[] =>
  dartFiles(appLib).flatMap((path) => {
    const relativePath = posixRelative(appLib, path);
    const parts = relativePath.split("/");
    const content = readFileSync(path, "utf8");
    const forbiddenPackageErrors = dartPackageDirectives(content)
      .filter(
        ([packageName, imported]) =>
          APP_FORBIDDEN_PACKAGE_IMPORTS.has(packageName) ||
          APP_FORBIDDEN_PACKAGE_DIRECTIVES.has(`${packageName}/${imported}`),
      )
      .map(
        ([packageName, imported]) => `${relativePath}: application must not import package:${packageName}/${imported}`,
      );
    const boundaryErrors = dartDirectiveUris(content).flatMap((uri) => {
      const relativeImport = !uri.includes(":") ? resolve(dirname(path), uri) : undefined;
      const imported = uri.startsWith("package:fl_app/")
        ? uri.substring("package:fl_app/".length)
        : relativeImport !== undefined && isWithin(relativeImport, appLib)
          ? posixRelative(appLib, relativeImport)
          : undefined;
      if (imported === undefined) return [];
      const importedParts = imported.split("/");
      const sourceLayer = parts[0] ?? "";
      const targetLayer = importedParts[0] ?? "";
      const allowedDependencies = APPLICATION_LAYER_DEPENDENCIES.get(sourceLayer);
      return [
        ...(sourceLayer !== targetLayer && !allowedDependencies?.has(targetLayer)
          ? [`${relativePath}: dependency graph forbids ${sourceLayer} -> ${targetLayer} (${imported})`]
          : []),
        ...(parts[0] === "app" && APP_STATE_OWNER_DIRECTORIES.has(parts[1] ?? "") && importedParts[0] === "routing"
          ? [`${relativePath}: app state owners must not depend on routing (${imported})`]
          : []),
        ...(parts.length > 1 &&
        parts[0] === "ui" &&
        parts[1] !== "core" &&
        importedParts.length > 1 &&
        importedParts[0] === "ui" &&
        importedParts[1] !== "core" &&
        importedParts[1] !== parts[1]
          ? [`${relativePath}: UI feature ${parts[1]} must not import feature ${importedParts[1]} (${imported})`]
          : []),
      ];
    });
    return [...forbiddenPackageErrors, ...boundaryErrors];
  });

export const validateMeasurementBoundary = (appLib = join(REPOSITORY_ROOT, "lib")): string[] => {
  const entrypoint = join(appLib, "measurement_main.dart");
  const source = existsSync(entrypoint) ? readFileSync(entrypoint, "utf8") : undefined;
  const entrypointErrors =
    source === undefined
      ? []
      : ["ENABLE_HTTP_MEASUREMENT", "ApiPerformanceProbe(", "FlutterHttpRuntimePerformanceMonitor()"]
          .filter((required) => !source.includes(required))
          .map((required) => `measurement_main.dart: measurement composition root is missing ${required}`);
  const boundaryErrors = dartFiles(appLib).flatMap((path) => {
    const relativePath = posixRelative(appLib, path);
    return relativePath !== "measurement_main.dart" &&
      !relativePath.startsWith("measurement/") &&
      /(?:import|export)\s+['"]package:fl_app\/(?:measurement\/|measurement_main\.dart)/.test(
        readFileSync(path, "utf8"),
      )
      ? [`${relativePath}: normal application code must not root the opt-in measurement graph`]
      : [];
  });
  return [...entrypointErrors, ...boundaryErrors];
};

const runStrings = (task: UnknownRecord): string[] => {
  const run = task.run;
  if (typeof run === "string") return [run];
  return Array.isArray(run) ? run.filter((value): value is string => typeof value === "string") : [];
};

const taskExecutionSource = (task: UnknownRecord, root: string): string => {
  const commands = runStrings(task);
  const taskRoot = typeof task.dir === "string" ? resolve(task.dir.replace("{{config_root}}", root)) : root;
  const referenced = commands.flatMap((command) =>
    [...command.matchAll(/(?<![A-Za-z0-9_./-])([A-Za-z0-9_./-]+\.(?:dart|ts))/g)].flatMap((match) => {
      const sourcePath = match[1] === undefined ? "" : resolve(taskRoot, match[1]);
      return sourcePath && existsSync(sourcePath) ? [readFileSync(sourcePath, "utf8")] : [];
    }),
  );
  return [...commands, ...referenced].join("\n");
};

const generationTaskOwns = (source: string, packageName: string): boolean => {
  if (packageName !== ".") return source.includes(packageName);
  return source
    .split("\n")
    .some((line) => line.includes("check_dart_generation.dart") && line.split(/\s+/).includes("."));
};

export const validateWorkspace = (root = REPOSITORY_ROOT): string[] => {
  const rootPubspecPath = join(root, "pubspec.yaml");
  const rootPubspecSource = readFileSync(rootPubspecPath, "utf8");
  const rootPubspec = asRecord(parseYaml(rootPubspecSource));
  const members = Array.isArray(rootPubspec.workspace)
    ? rootPubspec.workspace.filter((value): value is string => typeof value === "string")
    : [];
  if (members.length === 0) return ["pubspec.yaml: workspace must declare at least one member"];

  const discovered = new Set(
    ["apps", "packages"].flatMap((parent) =>
      fg.sync(`${parent}/*/pubspec.yaml`, { cwd: root, onlyFiles: true }).map(dirname),
    ),
  );
  const discoveryErrors = sortedDifference(discovered, new Set(members)).map(
    (member) => `pubspec.yaml: discovered Dart package ${member} is missing from workspace`,
  );

  const misePath = join(root, "mise.toml");
  const mise = existsSync(misePath) ? asRecord(parseToml(readFileSync(misePath, "utf8"))) : {};
  const tasks = asRecord(mise.tasks);
  const testUmbrella = runStrings(asRecord(tasks.test)).join("\n");
  const generation = Object.entries(tasks).filter(([name]) => name.includes("generate") && !name.endsWith(":check"));
  const generationChecks = Object.entries(tasks).filter(
    ([name]) => name.includes("generate") && name.endsWith(":check"),
  );
  const generationSources = generation.map(([, task]) => taskExecutionSource(asRecord(task), root));
  const generationCheckSources = generationChecks.map(([, task]) => taskExecutionSource(asRecord(task), root));

  const memberErrors = (
    [[".", root, rootPubspecSource], ...members.map((member) => [member, join(root, member), undefined])] as Array<
      [string, string, string | undefined]
    >
  ).flatMap(([member, packageRoot, providedSource]) => {
    const pubspecPath = join(packageRoot, "pubspec.yaml");
    if (!existsSync(pubspecPath)) {
      return [`pubspec.yaml: workspace member ${member} has no pubspec.yaml`];
    }
    const source = providedSource ?? readFileSync(pubspecPath, "utf8");
    const pubspec = asRecord(parseYaml(source));
    const resolutionErrors =
      member !== "." && pubspec.resolution !== "workspace"
        ? [`${member}/pubspec.yaml: resolution must be workspace`]
        : [];
    const hasTests = fg.sync("test/**/*_test.dart", { cwd: packageRoot, onlyFiles: true }).length > 0;
    const expectedDirectory = member === "." ? "{{config_root}}" : `{{config_root}}/${member}`;
    const owningTasks = Object.entries(tasks)
      .filter(([, value]) => asRecord(value).dir === expectedDirectory)
      .filter(([, value]) => runStrings(asRecord(value)).some((run) => /^(?:flutter|dart) test(?:\s|$)/.test(run)))
      .map(([name]) => name);
    const owner = member === "." ? "root package" : `workspace member ${member}`;
    const testErrors = !hasTests
      ? []
      : owningTasks.length === 0
        ? [`mise.toml: ${owner} has tests but no owning test task`]
        : owningTasks.some((name) => testUmbrella.includes(`mise run ${name}`))
          ? []
          : [`mise.toml: ${owner} test task is missing from tasks.test`];
    const devDependencies = asRecord(pubspec.dev_dependencies);
    const generationErrors = !("build_runner" in devDependencies)
      ? []
      : [
          ...(generationSources.some(
            (generationSource) =>
              generationTaskOwns(generationSource, member) && generationSource.includes("build_runner"),
          )
            ? []
            : [`mise.toml: build_runner ${owner} has no owning generation task`]),
          ...(generationCheckSources.some((generationSource) => generationTaskOwns(generationSource, member))
            ? []
            : [`mise.toml: build_runner ${owner} has no owning generation check task`]),
        ];
    return [...resolutionErrors, ...testErrors, ...generationErrors];
  });
  return [...discoveryErrors, ...memberErrors];
};

export const validateDesignSystemCatalog = (root = REPOSITORY_ROOT): string[] => {
  const errors: string[] = [];
  const designSystemRoot = join(root, DESIGN_SYSTEM);
  const pubspecPath = join(designSystemRoot, "pubspec.yaml");
  const libRoot = join(designSystemRoot, "lib");
  if (!existsSync(pubspecPath)) return [`${DESIGN_SYSTEM}/pubspec.yaml: design system is missing`];
  if (!existsSync(libRoot)) errors.push(`${DESIGN_SYSTEM}/lib: design-system library is missing`);
  const rootPubspecPath = join(root, "pubspec.yaml");
  if (existsSync(rootPubspecPath) && !readFileSync(rootPubspecPath, "utf8").includes(`  - ${DESIGN_SYSTEM}\n`)) {
    errors.push(`pubspec.yaml: ${DESIGN_SYSTEM} must be a Pub workspace member`);
  }
  const pubspec = asRecord(parseYaml(readFileSync(pubspecPath, "utf8")));
  if (pubspec.resolution !== "workspace") errors.push(`${DESIGN_SYSTEM}/pubspec.yaml: resolution must be workspace`);
  const dependencies = new Set(Object.keys(asRecord(pubspec.dependencies)));
  const unexpectedDependencies = sortedDifference(dependencies, CATALOG_ALLOWED_DEPENDENCIES);
  const missingDependencies = sortedDifference(CATALOG_ALLOWED_DEPENDENCIES, dependencies);
  if (unexpectedDependencies.length > 0) {
    errors.push(
      `${DESIGN_SYSTEM}/pubspec.yaml: design-system dependencies must not include ${unexpectedDependencies.join(", ")}`,
    );
  }
  if (missingDependencies.length > 0)
    errors.push(
      `${DESIGN_SYSTEM}/pubspec.yaml: design-system dependencies are missing ${missingDependencies.join(", ")}`,
    );
  const unexpectedDevDependencies = sortedDifference(
    new Set(Object.keys(asRecord(pubspec.dev_dependencies))),
    CATALOG_ALLOWED_DEV_DEPENDENCIES,
  );
  if (unexpectedDevDependencies.length > 0) {
    errors.push(
      `${DESIGN_SYSTEM}/pubspec.yaml: design-system dev dependencies must not include ${unexpectedDevDependencies.join(", ")}`,
    );
  }
  errors.push(
    ...dartFiles(libRoot).flatMap((path) => {
      const source = readFileSync(path, "utf8");
      const ownsUseCase = source.includes("@widgetbook.UseCase");
      const allowed = isWithin(path, join(libRoot, "src", "catalog", "widgetbook"))
        ? CATALOG_ALLOWED_WIDGETBOOK_PACKAGE_IMPORTS
        : ownsUseCase && isWithin(path, join(libRoot, "src", "catalog"))
          ? CATALOG_ALLOWED_WIDGETBOOK_PACKAGE_IMPORTS
          : ownsUseCase &&
              (isWithin(path, join(libRoot, "src", "widgets")) || isWithin(path, join(libRoot, "src", "foundations")))
            ? CATALOG_ALLOWED_COMPONENT_PACKAGE_IMPORTS
            : isWithin(path, join(libRoot, "src", "foundations"))
              ? CATALOG_ALLOWED_FOUNDATION_PACKAGE_IMPORTS
              : isWithin(path, join(libRoot, "src", "catalog"))
                ? CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS
                : CATALOG_ALLOWED_PACKAGE_IMPORTS;
      return dartPackageDirectives(source)
        .filter(([packageName]) => !allowed.has(packageName))
        .map(
          ([packageName, imported]) =>
            `${posixRelative(root, path)}: design system must not import package:${packageName}/${imported}`,
        );
    }),
    ...dartFiles(join(designSystemRoot, "test")).flatMap((path) =>
      dartPackageDirectives(readFileSync(path, "utf8"))
        .filter(([packageName]) => !CATALOG_ALLOWED_TEST_PACKAGE_IMPORTS.has(packageName))
        .map(
          ([packageName, imported]) =>
            `${posixRelative(root, path)}: design system must not import package:${packageName}/${imported}`,
        ),
    ),
  );
  const designSystemApiPath = join(libRoot, "design_system.dart");
  if (!existsSync(designSystemApiPath))
    errors.push("packages/design_system/lib/design_system.dart: public design-system API is missing");
  else {
    const api = readFileSync(designSystemApiPath, "utf8");
    if (api.includes("catalog/") || api.includes("widgetbook")) {
      errors.push("packages/design_system/lib/design_system.dart: production API must not export catalog sources");
    }
    const exports = [...api.matchAll(/export ['"](src\/(?:widgets|foundations)\/[^'"]+\.dart)['"](.*?);/gs)]
      .map((match) => [match[1], match[2]] as const)
      .filter((entry): entry is readonly [string, string] => entry[0] !== undefined && entry[1] !== undefined)
      .sort(([left], [right]) => left.localeCompare(right));
    errors.push(
      ...exports.flatMap(([exported, clause]) => {
        const showListErrors = /\bshow\b/.test(clause)
          ? []
          : [`packages/design_system/lib/design_system.dart: ${exported} must use an explicit show list`];
        if (!exported.startsWith("src/widgets/")) return showListErrors;
        const widgetPath = join(libRoot, exported);
        if (!existsSync(widgetPath)) {
          return [...showListErrors, `${posixRelative(root, widgetPath)}: exported widget source is missing`];
        }
        const widgetSource = readFileSync(widgetPath, "utf8");
        return [
          ...showListErrors,
          ...(!widgetSource.includes("@widgetbook.UseCase")
            ? [`${posixRelative(root, widgetPath)}: exported widget source must colocate a Widgetbook UseCase`]
            : []),
        ];
      }),
    );
  }
  return errors;
};

export const validateUiPrimitives = (appLib = join(REPOSITORY_ROOT, "lib")): string[] =>
  dartFiles(join(appLib, "ui")).flatMap((path) => {
    const content = readFileSync(path, "utf8");
    return [...RAW_UI_PRIMITIVES]
      .filter(([pattern]) => pattern.test(content))
      .map(
        ([pattern, replacement]) =>
          `${posixRelative(appLib, path)}: raw UI primitive matching ${pattern.source} is forbidden; use ${replacement}`,
      );
  });

export const validateSemanticIds = (appLib = join(REPOSITORY_ROOT, "lib")): string[] =>
  dartFiles(appLib).flatMap((path) => {
    if (path.endsWith(".g.dart") || path.endsWith(".freezed.dart")) return [];
    const relativePath = posixRelative(appLib, path);
    const content = readFileSync(path, "utf8");
    return [
      ...(relativePath !== SEMANTIC_ID_CATALOG && /\bSemanticId\s*\(/.test(content)
        ? [`${relativePath}: SemanticId values must be declared in ${SEMANTIC_ID_CATALOG}`]
        : []),
      ...(relativePath.startsWith("ui/") && /\bidentifier\s*:\s*['"]/.test(content)
        ? [`${relativePath}: Semantics.identifier must use the typed application automation catalog`]
        : []),
    ];
  });

export const validateStateOwnerPlacement = (appLib = join(REPOSITORY_ROOT, "lib")): string[] =>
  dartFiles(join(appLib, "ui")).flatMap((path) => {
    if (path.endsWith(".g.dart") || path.endsWith(".freezed.dart")) return [];
    const relativePath = posixRelative(appLib, path);
    const parts = relativePath.split("/");
    const content = readFileSync(path, "utf8");
    const ownerClasses = directMatches(content, PROVIDER_OWNER_CLASS);
    if (ownerClasses.length === 0) return [];

    const isCoreOwner = parts[1] === "core";
    const isPageOwner = parts.includes("pages");
    const isFlowOwner = parts.includes("flow");
    return [
      ...(parts.includes("view_models") || (!isCoreOwner && !isPageOwner && !isFlowOwner)
        ? [
            `${relativePath}: UI state owner ${ownerClasses.join(", ")} must be placed under pages/<page>, flow, or ui/core`,
          ]
        : []),
      ...(isFlowOwner && !/\bbuild\s*\(\s*FlowInstanceId\b/.test(content)
        ? [`${relativePath}: Business flow state owner must use FlowInstanceId as its provider family key`]
        : []),
    ];
  });

export const validateCodeGeneration = (appLib = join(REPOSITORY_ROOT, "lib")): string[] => {
  const sourceFiles = dartFiles(appLib).filter((path) => !path.endsWith(".g.dart") && !path.endsWith(".freezed.dart"));
  const typedFixedRoutes = new Set(
    sourceFiles.flatMap((path) =>
      posixRelative(appLib, path) === "routing/fixed_routes.dart"
        ? directMatches(readFileSync(path, "utf8"), /@TypedGoRoute<([A-Za-z0-9_]+)>/g)
        : [],
    ),
  );
  const sourceErrors = sourceFiles.flatMap((path) => {
    const content = readFileSync(path, "utf8");
    const relativePath = posixRelative(appLib, path);
    const providerErrors = DIRECT_PROVIDER_CONSTRUCTOR.test(content)
      ? [`${relativePath}: handwritten Riverpod provider declarations are forbidden; use @riverpod code generation`]
      : [];
    const ownerClasses = directMatches(content, PROVIDER_OWNER_CLASS);
    const annotationErrors =
      ownerClasses.length > 0 && !RIVERPOD_ANNOTATION.test(content)
        ? [`${relativePath}: ViewModel/Controller ${ownerClasses.join(", ")} must use @riverpod code generation`]
        : [];
    const riverpodGeneratedName = `${path.slice(path.lastIndexOf(sep) + 1, -extname(path).length)}.g.dart`;
    const riverpodErrors = !RIVERPOD_ANNOTATION.test(content)
      ? []
      : !content.includes(`part '${riverpodGeneratedName}';`)
        ? [`${relativePath}: @riverpod source must declare part '${riverpodGeneratedName}'`]
        : existsSync(join(dirname(path), riverpodGeneratedName))
          ? []
          : [`${relativePath}: generated Riverpod output ${riverpodGeneratedName} is missing`];
    const stateErrors =
      ownerClasses.length === 0
        ? []
        : sortedDifference(
            new Set(directMatches(content, VIEW_MODEL_STATE_CLASS)),
            new Set([...directMatches(content, SEALED_STATE_CLASS), ...directMatches(content, FREEZED_STATE_CLASS)]),
          ).map((state) => `${relativePath}: ViewModel state ${state} must use @freezed code generation`);
    const freezedGeneratedName = `${path.slice(path.lastIndexOf(sep) + 1, -extname(path).length)}.freezed.dart`;
    const freezedErrors = !content.includes("@freezed")
      ? []
      : !content.includes(`part '${freezedGeneratedName}';`)
        ? [`${relativePath}: @freezed source must declare part '${freezedGeneratedName}'`]
        : existsSync(join(dirname(path), freezedGeneratedName))
          ? []
          : [`${relativePath}: generated Freezed output ${freezedGeneratedName} is missing`];
    return [...providerErrors, ...annotationErrors, ...riverpodErrors, ...stateErrors, ...freezedErrors];
  });
  const missing = sortedDifference(REQUIRED_FIXED_ROUTE_TYPES, typedFixedRoutes);
  const fixedRouteErrors =
    missing.length > 0
      ? [
          `routing/fixed_routes.dart: fixed application routes must use go_router_builder; missing ${missing.join(", ")}`,
        ]
      : [];
  const appRouterPath = join(appLib, "routing", "app_router.dart");
  const appRouterSource = existsSync(appRouterPath) ? readFileSync(appRouterPath, "utf8") : undefined;
  const routerErrors =
    appRouterSource !== undefined &&
    (!appRouterSource.includes("GoRouter.routingConfig") || !appRouterSource.includes("...$appRoutes"))
      ? ["routing/app_router.dart: generated fixed routes must be composed with runtime RoutingConfig"]
      : [];
  return [...sourceErrors, ...fixedRouteErrors, ...routerErrors];
};

export const validateAdrs = (root = REPOSITORY_ROOT): string[] => {
  const errors: string[] = [];
  const adrDirectory = join(root, "docs", "adr");
  if (!existsSync(join(adrDirectory, "template.md"))) errors.push("docs/adr/template.md: ADR template is missing");
  const records = existsSync(adrDirectory)
    ? fg.sync("*.md", { absolute: true, cwd: adrDirectory, onlyFiles: true }).flatMap((path) => {
        const match = ADR_FILE_NAME.exec(path.slice(path.lastIndexOf(sep) + 1));
        return match?.[1] === undefined ? [] : [[Number.parseInt(match[1], 10), path] as const];
      })
    : [];
  if (records.length === 0) errors.push("docs/adr: at least one numbered ADR is required");
  const duplicateNumbers = new Set(
    records.map(([number]) => number).filter((number, index, numbers) => numbers.indexOf(number) !== index),
  );
  errors.push(
    ...records
      .sort((left, right) => left[1].localeCompare(right[1]))
      .flatMap(([number, path]) => {
        const relativePath = posixRelative(root, path);
        const padded = number.toString().padStart(4, "0");
        const content = readFileSync(path, "utf8");
        return [
          ...(duplicateNumbers.has(number) ? [`${relativePath}: duplicate ADR number ${padded}`] : []),
          ...(content.startsWith(`# ADR ${padded}:`)
            ? []
            : [`${relativePath}: title must start with '# ADR ${padded}:'`]),
          ...(/^- Status: (?:Proposed|Accepted|Superseded|Rejected)$/m.test(content)
            ? []
            : [`${relativePath}: ADR Status is missing or invalid`]),
          ...(/^- Date: \d{4}-\d{2}-\d{2}$/m.test(content) ? [] : [`${relativePath}: ADR Date must use YYYY-MM-DD`]),
          ...ADR_REQUIRED_HEADINGS.filter(
            (alternatives) => !alternatives.some((heading) => content.includes(heading)),
          ).map((alternatives) => `${relativePath}: required ADR section is missing (${alternatives.join(" or ")})`),
        ];
      }),
  );
  errors.push(
    ...fg
      .sync("docs/**/*.md", { absolute: true, cwd: root, onlyFiles: true })
      .filter((path) => dirname(path) !== adrDirectory && ADR_FILE_NAME.test(path.slice(path.lastIndexOf(sep) + 1)))
      .map((path) => `${posixRelative(root, path)}: numbered ADRs must be placed in docs/adr`),
  );
  return errors;
};

export const validateArchitecture = (root = REPOSITORY_ROOT): string[] => {
  const appLib = join(root, "lib");
  return [
    ...validateStructure(appLib),
    ...validateImportBoundaries(appLib),
    ...validateMeasurementBoundary(appLib),
    ...validateWorkspace(root),
    ...validateDesignSystemCatalog(root),
    ...validateUiPrimitives(appLib),
    ...validateSemanticIds(appLib),
    ...validateStateOwnerPlacement(appLib),
    ...validateCodeGeneration(appLib),
    ...validateAdrs(root),
  ];
};

export const main = (root = REPOSITORY_ROOT): number => {
  const errors = validateArchitecture(root);
  if (errors.length > 0) {
    errors.forEach((error) => {
      console.error(`ERROR: ${error}`);
    });
    return 1;
  }
  console.log("Architecture structure and import boundaries are valid.");
  return 0;
};

if (process.argv[1] !== undefined && pathToFileURL(resolve(process.argv[1])).href === import.meta.url) {
  process.exitCode = main();
}
