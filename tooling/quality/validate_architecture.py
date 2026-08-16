# /// script
# requires-python = ">=3.14,<3.15"
# ///

from __future__ import annotations

import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP_LIB = ROOT / "lib"
DESIGN_SYSTEM = Path("packages/design_system")

ALLOWED_LIB_DIRECTORIES = {
    "app",
    "bootstrap",
    "config",
    "data",
    "domain",
    "l10n",
    "measurement",
    "routing",
    "ui",
}
REQUIRED_FILES = {
    "app/app.dart",
    "bootstrap/app_config.dart",
    "bootstrap/bootstrap.dart",
    "measurement_main.dart",
    "ui/core/automation/automation_ids.dart",
}
REQUIRED_DIRECTORIES = {
    "ui/core/ui",
    "ui/login",
    "ui/menu",
    "ui/splash",
}
PACKAGE_IMPORT = re.compile(r"import\s+['\"]package:fl_app/([^'\"]+)['\"]")
APP_FORBIDDEN_PACKAGE_IMPORTS = {
    "widgetbook",
    "widgetbook_annotation",
    "widgetbook_generator",
}
CATALOG_ALLOWED_DEPENDENCIES = {
    "flutter",
    "google_fonts",
    "widgetbook",
    "widgetbook_annotation",
}
CATALOG_ALLOWED_PACKAGE_IMPORTS = {
    "design_system",
    "flutter",
    "widgetbook",
    "widgetbook_annotation",
}
CATALOG_ALLOWED_FOUNDATION_PACKAGE_IMPORTS = CATALOG_ALLOWED_PACKAGE_IMPORTS | {"google_fonts"}
CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS = CATALOG_ALLOWED_PACKAGE_IMPORTS | {"flutter_localizations"}
CATALOG_ALLOWED_TEST_PACKAGE_IMPORTS = CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS | {"flutter_test"}
CATALOG_ALLOWED_DEV_DEPENDENCIES = {
    "build_runner",
    "flutter_lints",
    "flutter_localizations",
    "flutter_test",
    "widgetbook_generator",
}
RAW_UI_PRIMITIVES = {
    r"(?<![A-Za-z0-9_])FilledButton\(": "ds.Button",
    r"(?<![A-Za-z0-9_])(?<!ds\.)IconButton\(": "ds.IconButton",
    r"(?<![A-Za-z0-9_])OutlinedButton\(": "ds.Button",
    r"(?<![A-Za-z0-9_])TextButton\(": "ds.Button",
    r"(?<![A-Za-z0-9_])showDialog<": "ds.showConfirmDialog or a typed UiEffect handler",
    r"(?<![A-Za-z0-9_])showModalBottomSheet<": "ds.showBottomSheet or a typed UiEffect handler",
    r"ScaffoldMessenger\.of\(": "ds.showSnackbar or a typed UiEffect handler",
    r"\bcontext\.(?:go|goNamed|push|pushNamed|pop)\(": "a typed NavigationIntent handled by routing/navigation_intent_executor.dart",
    r"\bGoRouter\.of\(": "a typed NavigationIntent handled by routing/navigation_intent_executor.dart",
}
DIRECT_PROVIDER_CONSTRUCTOR = re.compile(
    r"(?<![A-Za-z0-9_])(?:Provider|FutureProvider|StreamProvider|NotifierProvider|AsyncNotifierProvider|"
    r"StateNotifierProvider)(?:\s*<|\s*\(|\.)"
)
RIVERPOD_ANNOTATION = re.compile(r"@(?:riverpod|Riverpod(?:\([^\n]*\))?)")
PROVIDER_OWNER_CLASS = re.compile(r"\bclass\s+(_?[A-Za-z0-9_]*(?:ViewModel|Controller))\b")
VIEW_MODEL_STATE_CLASS = re.compile(r"\bclass\s+([A-Z][A-Za-z0-9_]*State)\b")
SEALED_STATE_CLASS = re.compile(r"\bsealed\s+class\s+([A-Z][A-Za-z0-9_]*State)\b")
FREEZED_STATE_CLASS = re.compile(
    r"@freezed\s+(?:(?:sealed|abstract|final)\s+)*class\s+([A-Za-z0-9_]+State)\b",
    re.MULTILINE,
)
REQUIRED_FIXED_ROUTE_TYPES = {
    "SplashRoute",
    "LoginRoute",
    "SessionLoadingRoute",
    "ConfigurationErrorRoute",
    "MenuRoute",
}
AUTOMATION_ID_CONSTRUCTION = re.compile(r"\bAutomationId\s*\(")
RAW_SEMANTICS_IDENTIFIER = re.compile(r"\bidentifier\s*:\s*['\"]")
AUTOMATION_ID_CATALOG = Path("ui/core/automation/automation_ids.dart")
ADR_FILE_NAME = re.compile(r"^(\d{4})-[a-z0-9]+(?:-[a-z0-9]+)*\.md$")
ADR_REQUIRED_HEADINGS = (
    ("## 背景", "## 文脈"),
    ("## 決定",),
    ("## 却下案",),
    ("## 影響", "## 帰結"),
    ("## 検証方法", "## 検証"),
    ("## 再評価条件",),
)


def _dart_files(root: Path) -> list[Path]:
    return sorted(path for path in root.rglob("*.dart") if path.is_file())


def validate_structure(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    actual_directories = {path.name for path in app_lib.iterdir() if path.is_dir()}
    for unexpected in sorted(actual_directories - ALLOWED_LIB_DIRECTORIES):
        errors.append(f"lib/{unexpected}: top-level directory is not part of the agreed structure")
    for relative_path in sorted(REQUIRED_FILES):
        if not (app_lib / relative_path).is_file():
            errors.append(f"lib/{relative_path}: required architecture file is missing")
    for relative_path in sorted(REQUIRED_DIRECTORIES):
        if not (app_lib / relative_path).is_dir():
            errors.append(f"lib/{relative_path}: required architecture directory is missing")
    return errors


def validate_import_boundaries(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    for path in _dart_files(app_lib):
        relative = path.relative_to(app_lib)
        parts = relative.parts
        content = path.read_text(encoding="utf-8")
        for package, imported in _dart_package_directives(content):
            if package in APP_FORBIDDEN_PACKAGE_IMPORTS:
                errors.append(f"{relative}: application must not import package:{package}/{imported}")
        imports = PACKAGE_IMPORT.findall(content)
        for imported in imports:
            imported_parts = Path(imported).parts
            if parts[0] == "data" and imported_parts[0] in {"app", "bootstrap", "routing", "ui"}:
                errors.append(f"{relative}: data must not import {imported}")
            if parts[0] == "domain" and imported_parts[0] in {"app", "bootstrap", "data", "routing", "ui"}:
                errors.append(f"{relative}: domain must not import {imported}")
            if parts[0] == "ui" and imported_parts[0] == "data":
                errors.append(f"{relative}: UI must depend on an abstract provider, not {imported}")
            if (
                len(parts) > 1
                and parts[0] == "ui"
                and parts[1] != "core"
                and len(imported_parts) > 1
                and imported_parts[0] == "ui"
                and imported_parts[1] not in {"core", parts[1]}
            ):
                errors.append(
                    f"{relative}: UI feature {parts[1]} must not import feature {imported_parts[1]} ({imported})"
                )
    return errors


def validate_measurement_boundary(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    entrypoint = app_lib / "measurement_main.dart"
    if entrypoint.is_file():
        source = entrypoint.read_text(encoding="utf-8")
        for required in (
            "ENABLE_HTTP_MEASUREMENT",
            "ApiPerformanceProbe(",
            "FlutterHttpRuntimePerformanceMonitor()",
        ):
            if required not in source:
                errors.append(
                    f"measurement_main.dart: measurement composition root is missing {required}"
                )

    for path in _dart_files(app_lib):
        relative = path.relative_to(app_lib)
        if relative == Path("measurement_main.dart") or relative.parts[0] == "measurement":
            continue
        source = path.read_text(encoding="utf-8")
        if re.search(
            r"(?:import|export)\s+['\"]package:fl_app/(?:measurement/|measurement_main\.dart)",
            source,
        ):
            errors.append(
                f"{relative}: normal application code must not root the opt-in measurement graph"
            )
    return errors


def validate_workspace(root: Path = ROOT) -> list[str]:
    root_pubspec = (root / "pubspec.yaml").read_text(encoding="utf-8")
    mise_path = root / "mise.toml"
    mise = mise_path.read_text(encoding="utf-8") if mise_path.is_file() else ""
    errors: list[str] = []
    members = re.findall(r"^\s*-\s+([^\s#]+)\s*$", _yaml_section(root_pubspec, "workspace"), re.MULTILINE)
    if not members:
        return ["pubspec.yaml: workspace must declare at least one member"]
    discovered_members = {
        pubspec.parent.relative_to(root).as_posix()
        for parent in ("apps", "packages")
        if (root / parent).is_dir()
        for pubspec in (root / parent).glob("*/pubspec.yaml")
    }
    undeclared_members = discovered_members - set(members)
    for member in sorted(undeclared_members):
        errors.append(f"pubspec.yaml: discovered Dart package {member} is missing from workspace")

    task_blocks = {
        name: match.group("body")
        for match in re.finditer(
            r'^\[tasks\.(?:"(?P<quoted>[^"]+)"|(?P<plain>[A-Za-z0-9_-]+))\]\s*\n'
            r'(?P<body>.*?)(?=^\[|\Z)',
            mise,
            re.MULTILINE | re.DOTALL,
        )
        for name in [match.group("quoted") or match.group("plain")]
        if name is not None
    }
    test_umbrella = task_blocks.get("test", "")
    generation_tasks = {
        name: body
        for name, body in task_blocks.items()
        if "generate" in name and not name.endswith(":check")
    }
    generation_check_tasks = {
        name: body
        for name, body in task_blocks.items()
        if "generate" in name and name.endswith(":check")
    }
    generation_execution = {
        name: _task_execution_source(body, root) for name, body in generation_tasks.items()
    }
    generation_check_execution = {
        name: _task_execution_source(body, root)
        for name, body in generation_check_tasks.items()
    }

    package_entries = [(".", root, root_pubspec), *[
        (member, root / member, None)
        for member in members
    ]]
    for member, package_root, package_source in package_entries:
        package_root = root / member
        package_pubspec = package_root / "pubspec.yaml"
        if not package_pubspec.is_file():
            errors.append(f"pubspec.yaml: workspace member {member} has no pubspec.yaml")
            continue
        package_source = package_source or package_pubspec.read_text(encoding="utf-8")
        if member != "." and "resolution: workspace" not in package_source:
            errors.append(f"{member}/pubspec.yaml: resolution must be workspace")

        has_tests = any((package_root / "test").rglob("*_test.dart")) if (package_root / "test").is_dir() else False
        if has_tests:
            expected_directory = (
                'dir = "{{config_root}}"'
                if member == "."
                else f'dir = "{{{{config_root}}}}/{member}"'
            )
            owning_tasks = [
                name
                for name, body in task_blocks.items()
                if expected_directory in body
                and re.search(r'run\s*=\s*"(?:flutter|dart) test(?:\s|")', body)
            ]
            if not owning_tasks:
                owner = "root package" if member == "." else f"workspace member {member}"
                errors.append(f"mise.toml: {owner} has tests but no owning test task")
            elif not any(f"mise run {name}" in test_umbrella for name in owning_tasks):
                owner = "root package" if member == "." else f"workspace member {member}"
                errors.append(f"mise.toml: {owner} test task is missing from tasks.test")

        if "build_runner:" in _yaml_section(package_source, "dev_dependencies"):
            owner = "root package" if member == "." else f"workspace member {member}"
            if not any(
                _generation_task_owns(source, member) and "build_runner" in source
                for source in generation_execution.values()
            ):
                errors.append(
                    f"mise.toml: build_runner {owner} has no owning generation task"
                )
            if not any(
                _generation_task_owns(source, member)
                for source in generation_check_execution.values()
            ):
                errors.append(
                    f"mise.toml: build_runner {owner} has no owning generation check task"
                )
    return errors


def _generation_task_owns(source: str, package: str) -> bool:
    if package != ".":
        return package in source
    return any(
        "check_dart_generation.dart" in line and package in line.split()
        for line in source.splitlines()
    )


def _task_execution_source(body: str, root: Path) -> str:
    commands = re.findall(r'^\s*run\s*=\s*"([^"]+)"', body, re.MULTILINE)
    source = "\n".join(commands)
    referenced_sources: list[str] = []
    for command in commands:
        for relative in re.findall(r"(?<![A-Za-z0-9_./-])([A-Za-z0-9_./-]+\.(?:dart|py))", command):
            path = root / relative
            if path.is_file():
                referenced_sources.append(path.read_text(encoding="utf-8"))
    return "\n".join([source, *referenced_sources])


def _yaml_section(content: str, section: str) -> str:
    match = re.search(
        rf"^{re.escape(section)}:\s*\n(?P<body>(?:^(?:  |\s*$).*\n?)*)",
        content,
        re.MULTILINE,
    )
    return match.group("body") if match is not None else ""


def _direct_yaml_keys(content: str, section: str) -> set[str]:
    return set(re.findall(r"^  ([A-Za-z0-9_]+):", _yaml_section(content, section), re.MULTILINE))


def _dart_package_directives(content: str) -> list[tuple[str, str]]:
    directives: list[tuple[str, str]] = []
    directive = re.compile(r"(?:import|export)\s+(['\"])(package:([^/'\"]+)/([^'\"\r\n]+))\1")
    index = 0
    while index < len(content):
        if content.startswith("//", index):
            newline = content.find("\n", index + 2)
            index = len(content) if newline == -1 else newline + 1
            continue
        if content.startswith("/*", index):
            depth = 1
            index += 2
            while index < len(content) and depth:
                if content.startswith("/*", index):
                    depth += 1
                    index += 2
                elif content.startswith("*/", index):
                    depth -= 1
                    index += 2
                else:
                    index += 1
            continue
        if content[index] in {"'", '"'}:
            quote = content[index]
            triple = content.startswith(quote * 3, index)
            delimiter = quote * (3 if triple else 1)
            index += len(delimiter)
            while index < len(content):
                if content.startswith(delimiter, index):
                    index += len(delimiter)
                    break
                if content[index] == "\\":
                    index += 2
                else:
                    index += 1
            continue
        if content.startswith(("import", "export"), index):
            match = directive.match(content, index)
            if match is not None:
                directives.append((match.group(3), match.group(4)))
                index = match.end()
                continue
        index += 1
    return directives


def validate_design_system_catalog(root: Path = ROOT) -> list[str]:
    errors: list[str] = []
    design_system_root = root / DESIGN_SYSTEM
    pubspec_path = design_system_root / "pubspec.yaml"
    lib_root = design_system_root / "lib"
    catalog_app_path = lib_root / "src" / "catalog" / "design_system_catalog_app.dart"
    catalog_generated_path = lib_root / "src" / "catalog" / "design_system_catalog_app.directories.g.dart"
    design_system_api_path = lib_root / "design_system.dart"
    catalog_library_path = lib_root / "catalog.dart"
    root_pubspec_path = root / "pubspec.yaml"

    if not pubspec_path.is_file():
        return [f"{DESIGN_SYSTEM}/pubspec.yaml: design system is missing"]
    if not lib_root.is_dir():
        errors.append(f"{DESIGN_SYSTEM}/lib: design-system library is missing")

    if root_pubspec_path.is_file():
        root_pubspec = root_pubspec_path.read_text(encoding="utf-8")
        if f"  - {DESIGN_SYSTEM}\n" not in root_pubspec:
            errors.append(f"pubspec.yaml: {DESIGN_SYSTEM} must be a Pub workspace member")

    pubspec = pubspec_path.read_text(encoding="utf-8")
    if "resolution: workspace" not in pubspec:
        errors.append(f"{DESIGN_SYSTEM}/pubspec.yaml: resolution must be workspace")
    dependencies = _direct_yaml_keys(pubspec, "dependencies")
    unexpected_dependencies = dependencies - CATALOG_ALLOWED_DEPENDENCIES
    missing_dependencies = CATALOG_ALLOWED_DEPENDENCIES - dependencies
    if unexpected_dependencies:
        errors.append(
            f"{DESIGN_SYSTEM}/pubspec.yaml: design-system dependencies must not include "
            + ", ".join(sorted(unexpected_dependencies))
        )
    if missing_dependencies:
        errors.append(
            f"{DESIGN_SYSTEM}/pubspec.yaml: integrated catalog dependencies are missing "
            + ", ".join(sorted(missing_dependencies))
        )
    dev_dependencies = _direct_yaml_keys(pubspec, "dev_dependencies")
    unexpected_dev_dependencies = dev_dependencies - CATALOG_ALLOWED_DEV_DEPENDENCIES
    if unexpected_dev_dependencies:
        errors.append(
            f"{DESIGN_SYSTEM}/pubspec.yaml: design-system dev dependencies must not include "
            + ", ".join(sorted(unexpected_dev_dependencies))
        )

    for path in _dart_files(lib_root):
        allowed_imports = CATALOG_ALLOWED_PACKAGE_IMPORTS
        if path.is_relative_to(lib_root / "src" / "foundations"):
            allowed_imports = CATALOG_ALLOWED_FOUNDATION_PACKAGE_IMPORTS
        elif path.is_relative_to(lib_root / "src" / "catalog"):
            allowed_imports = CATALOG_ALLOWED_CATALOG_PACKAGE_IMPORTS
        relative = path.relative_to(root)
        content = path.read_text(encoding="utf-8")
        for package, imported in _dart_package_directives(content):
            if package not in allowed_imports:
                errors.append(f"{relative}: design system must not import package:{package}/{imported}")

    for path in _dart_files(design_system_root / "test"):
        relative = path.relative_to(root)
        content = path.read_text(encoding="utf-8")
        for package, imported in _dart_package_directives(content):
            if package not in CATALOG_ALLOWED_TEST_PACKAGE_IMPORTS:
                errors.append(f"{relative}: design system must not import package:{package}/{imported}")

    if not design_system_api_path.is_file():
        errors.append("packages/design_system/lib/design_system.dart: public design-system API is missing")
    else:
        design_system_api = design_system_api_path.read_text(encoding="utf-8")
        if "catalog/" in design_system_api or "widgetbook" in design_system_api:
            errors.append(
                "packages/design_system/lib/design_system.dart: production API must not export catalog sources"
            )
        public_exports = {
            match.group("path"): match.group("clause")
            for match in re.finditer(
                r"export ['\"](?P<path>src/(?:widgets|foundations)/[^'\"]+\.dart)['\"]"
                r"(?P<clause>.*?);",
                design_system_api,
                re.DOTALL,
            )
        }
        for exported, clause in sorted(public_exports.items()):
            if not re.search(r"\bshow\b", clause):
                errors.append(
                    f"packages/design_system/lib/design_system.dart: {exported} must use an explicit show list"
                )
        widget_exports = [
            exported for exported in public_exports if exported.startswith("src/widgets/")
        ]
        for exported in sorted(widget_exports):
            widget_path = lib_root / exported
            if not widget_path.is_file():
                errors.append(f"{widget_path.relative_to(root)}: exported widget source is missing")
                continue
            source = widget_path.read_text(encoding="utf-8")
            public_stateless_widgets = re.findall(
                r"class\s+([A-Z][A-Za-z0-9_]*)\s+extends\s+StatelessWidget\b",
                source,
            )
            for widget in sorted(public_stateless_widgets):
                if not re.search(rf"@widgetbook\.UseCase\([^)]*\btype:\s*{re.escape(widget)}\b", source):
                    errors.append(
                        f"{widget_path.relative_to(root)}: {widget} must declare its @widgetbook.UseCase in the same source"
                    )

    if not catalog_library_path.is_file():
        errors.append(f"{catalog_library_path.relative_to(root)}: generated catalog tree library is missing")
    if not catalog_app_path.is_file() or "@widgetbook.App()" not in catalog_app_path.read_text(encoding="utf-8"):
        errors.append(f"{catalog_app_path.relative_to(root)}: catalog app must declare @widgetbook.App()")
    if not catalog_generated_path.is_file():
        errors.append(f"{catalog_generated_path.relative_to(root)}: generated Widgetbook directories are missing")

    return errors


def validate_ui_primitives(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    ui_root = app_lib / "ui"
    for path in _dart_files(ui_root):
        content = path.read_text(encoding="utf-8")
        relative = path.relative_to(app_lib)
        for pattern, replacement in RAW_UI_PRIMITIVES.items():
            if re.search(pattern, content):
                errors.append(f"{relative}: raw UI primitive matching {pattern} is forbidden; use {replacement}")
    return errors


def validate_automation_ids(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    for path in _dart_files(app_lib):
        if path.name.endswith((".g.dart", ".freezed.dart")):
            continue
        relative = path.relative_to(app_lib)
        content = path.read_text(encoding="utf-8")
        if relative != AUTOMATION_ID_CATALOG and AUTOMATION_ID_CONSTRUCTION.search(content):
            errors.append(f"{relative}: AutomationId values must be declared in {AUTOMATION_ID_CATALOG}")
        if relative.parts[0] == "ui" and RAW_SEMANTICS_IDENTIFIER.search(content):
            errors.append(f"{relative}: Semantics.identifier must use the typed application automation catalog")
    return errors


def validate_code_generation(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    typed_fixed_routes: set[str] = set()
    for path in _dart_files(app_lib):
        if path.name.endswith((".g.dart", ".freezed.dart")):
            continue
        content = path.read_text(encoding="utf-8")
        relative = path.relative_to(app_lib)

        if DIRECT_PROVIDER_CONSTRUCTOR.search(content):
            errors.append(f"{relative}: handwritten Riverpod provider declarations are forbidden; use @riverpod code generation")

        owner_classes = PROVIDER_OWNER_CLASS.findall(content)
        if owner_classes and not RIVERPOD_ANNOTATION.search(content):
            errors.append(
                f"{relative}: ViewModel/Controller {', '.join(owner_classes)} must use @riverpod code generation"
            )

        if RIVERPOD_ANNOTATION.search(content):
            generated_name = f"{path.stem}.g.dart"
            if f"part '{generated_name}';" not in content:
                errors.append(f"{relative}: @riverpod source must declare part '{generated_name}'")
            elif not path.with_name(generated_name).is_file():
                errors.append(f"{relative}: generated Riverpod output {generated_name} is missing")

        if owner_classes:
            state_classes = set(VIEW_MODEL_STATE_CLASS.findall(content))
            sealed_state_bases = set(SEALED_STATE_CLASS.findall(content))
            generated_states = set(FREEZED_STATE_CLASS.findall(content))
            for state_class in sorted(state_classes - sealed_state_bases - generated_states):
                errors.append(f"{relative}: ViewModel state {state_class} must use @freezed code generation")

        if "@freezed" in content:
            generated_name = f"{path.stem}.freezed.dart"
            if f"part '{generated_name}';" not in content:
                errors.append(f"{relative}: @freezed source must declare part '{generated_name}'")
            elif not path.with_name(generated_name).is_file():
                errors.append(f"{relative}: generated Freezed output {generated_name} is missing")

        if relative == Path("routing/fixed_routes.dart"):
            typed_fixed_routes.update(re.findall(r"@TypedGoRoute<([A-Za-z0-9_]+)>", content))

    missing_fixed_routes = REQUIRED_FIXED_ROUTE_TYPES - typed_fixed_routes
    if missing_fixed_routes:
        errors.append(
            "routing/fixed_routes.dart: fixed application routes must use go_router_builder; missing "
            + ", ".join(sorted(missing_fixed_routes))
        )
    app_router_path = app_lib / "routing" / "app_router.dart"
    if app_router_path.is_file():
        app_router = app_router_path.read_text(encoding="utf-8")
        if "GoRouter.routingConfig" not in app_router or "...$appRoutes" not in app_router:
            errors.append(
                "routing/app_router.dart: generated fixed routes must be composed with runtime RoutingConfig"
            )
    return errors


def validate_adrs(root: Path = ROOT) -> list[str]:
    errors: list[str] = []
    adr_directory = root / "docs" / "adr"
    template = adr_directory / "template.md"
    if not template.is_file():
        errors.append("docs/adr/template.md: ADR template is missing")

    records: list[tuple[int, Path]] = []
    if adr_directory.is_dir():
        for path in sorted(adr_directory.glob("*.md")):
            match = ADR_FILE_NAME.fullmatch(path.name)
            if match:
                records.append((int(match.group(1)), path))
    if not records:
        errors.append("docs/adr: at least one numbered ADR is required")

    seen_numbers: set[int] = set()
    for number, path in records:
        relative = path.relative_to(root)
        if number in seen_numbers:
            errors.append(f"{relative}: duplicate ADR number {number:04d}")
        seen_numbers.add(number)
        content = path.read_text(encoding="utf-8")
        if not content.startswith(f"# ADR {number:04d}:"):
            errors.append(f"{relative}: title must start with '# ADR {number:04d}:'")
        if not re.search(r"^- Status: (?:Proposed|Accepted|Superseded|Rejected)$", content, re.MULTILINE):
            errors.append(f"{relative}: ADR Status is missing or invalid")
        if not re.search(r"^- Date: \d{4}-\d{2}-\d{2}$", content, re.MULTILINE):
            errors.append(f"{relative}: ADR Date must use YYYY-MM-DD")
        for alternatives in ADR_REQUIRED_HEADINGS:
            if not any(heading in content for heading in alternatives):
                errors.append(f"{relative}: required ADR section is missing ({' or '.join(alternatives)})")

    docs_directory = root / "docs"
    if docs_directory.is_dir():
        for path in docs_directory.rglob("*.md"):
            if path.parent != adr_directory and ADR_FILE_NAME.fullmatch(path.name):
                errors.append(f"{path.relative_to(root)}: numbered ADRs must be placed in docs/adr")
    return errors


def main() -> int:
    errors = (
        validate_structure()
        + validate_import_boundaries()
        + validate_measurement_boundary()
        + validate_workspace()
        + validate_design_system_catalog()
        + validate_ui_primitives()
        + validate_automation_ids()
        + validate_code_generation()
        + validate_adrs()
    )
    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1
    print("Architecture structure and import boundaries are valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
