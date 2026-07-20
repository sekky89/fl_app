# /// script
# requires-python = ">=3.14,<3.15"
# ///

from __future__ import annotations

import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP_LIB = ROOT / "apps" / "business_app" / "lib"

ALLOWED_LIB_DIRECTORIES = {
    "app",
    "bootstrap",
    "config",
    "data",
    "domain",
    "l10n",
    "routing",
    "ui",
}
REQUIRED_FILES = {
    "app/app.dart",
    "bootstrap/app_config.dart",
    "bootstrap/bootstrap.dart",
    "ui/core/automation/automation_ids.dart",
}
REQUIRED_DIRECTORIES = {
    "ui/core/ui",
    "ui/login",
    "ui/menu",
    "ui/splash",
}
PACKAGE_IMPORT = re.compile(r"import\s+['\"]package:fl_app/([^'\"]+)['\"]")
RAW_UI_PRIMITIVES = {
    r"(?<![A-Za-z0-9_])FilledButton\(": "AppButton",
    r"(?<![A-Za-z0-9_])IconButton\(": "AppIconButton",
    r"(?<![A-Za-z0-9_])OutlinedButton\(": "AppButton",
    r"(?<![A-Za-z0-9_])TextButton\(": "AppButton",
    r"(?<![A-Za-z0-9_])showDialog<": "showAppConfirmDialog or a typed UiEffect handler",
    r"(?<![A-Za-z0-9_])showModalBottomSheet<": "the design-system bottom-sheet primitive or a typed UiEffect handler",
    r"ScaffoldMessenger\.of\(": "the design-system snackbar primitive or a typed UiEffect handler",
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
        errors.append(f"apps/business_app/lib/{unexpected}: top-level directory is not part of the agreed structure")
    for relative_path in sorted(REQUIRED_FILES):
        if not (app_lib / relative_path).is_file():
            errors.append(f"apps/business_app/lib/{relative_path}: required architecture file is missing")
    for relative_path in sorted(REQUIRED_DIRECTORIES):
        if not (app_lib / relative_path).is_dir():
            errors.append(f"apps/business_app/lib/{relative_path}: required architecture directory is missing")
    return errors


def validate_import_boundaries(app_lib: Path = APP_LIB) -> list[str]:
    errors: list[str] = []
    for path in _dart_files(app_lib):
        relative = path.relative_to(app_lib)
        parts = relative.parts
        content = path.read_text(encoding="utf-8")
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


def validate_workspace(root: Path = ROOT) -> list[str]:
    root_pubspec = (root / "pubspec.yaml").read_text(encoding="utf-8")
    package_pubspec = root / "packages" / "api_client" / "pubspec.yaml"
    errors: list[str] = []
    if "  - packages/api_client\n" not in root_pubspec:
        errors.append("pubspec.yaml: packages/api_client must be a Pub workspace member")
    if package_pubspec.is_file() and "resolution: workspace" not in package_pubspec.read_text(encoding="utf-8"):
        errors.append("packages/api_client/pubspec.yaml: resolution must be workspace")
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
        + validate_workspace()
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
