# /// script
# requires-python = ">=3.14,<3.15"
# ///

from __future__ import annotations

import importlib.util
import tempfile
import unittest
from pathlib import Path


MODULE_PATH = Path(__file__).with_name("validate_architecture.py")
SPEC = importlib.util.spec_from_file_location("architecture_validator", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
validator = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(validator)


class ArchitectureValidatorTest(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary_directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary_directory.cleanup)
        self.root = Path(self.temporary_directory.name)
        self.app_lib = self.root / "apps" / "business_app" / "lib"
        for relative in validator.REQUIRED_FILES:
            self._write(relative, "")
        for directory in validator.ALLOWED_LIB_DIRECTORIES:
            (self.app_lib / directory).mkdir(parents=True, exist_ok=True)
        for directory in validator.REQUIRED_DIRECTORIES:
            (self.app_lib / directory).mkdir(parents=True, exist_ok=True)
        self._write(
            "measurement_main.dart",
            "const enabled = 'ENABLE_HTTP_MEASUREMENT';\n"
            "void compose() { ApiPerformanceProbe(); FlutterHttpRuntimePerformanceMonitor(); }\n",
        )
        (self.root / "packages" / "api_client").mkdir(parents=True)
        (self.root / "pubspec.yaml").write_text(
            "workspace:\n"
            "  - packages/design_system\n"
            "  - packages/api_client\n",
            encoding="utf-8",
        )
        (self.root / "packages" / "api_client" / "pubspec.yaml").write_text(
            "name: api_client\nresolution: workspace\n",
            encoding="utf-8",
        )
        (self.root / "mise.toml").write_text(
            '[tasks."generate:dart"]\n'
            'run = "dart run build_runner build packages/design_system"\n'
            '[tasks."generate:dart:check"]\n'
            'run = "dart run generation_check.dart packages/design_system"\n'
            "[tasks.test]\n"
            'run = []\n',
            encoding="utf-8",
        )
        self.catalog_root = self.root / validator.DESIGN_SYSTEM
        (self.catalog_root / "lib" / "src" / "catalog").mkdir(parents=True)
        (self.catalog_root / "lib" / "src" / "widgets").mkdir(parents=True)
        (self.catalog_root / "pubspec.yaml").write_text(
            "name: design_system\n"
            "resolution: workspace\n"
            "dependencies:\n"
            "  flutter:\n"
            "    sdk: flutter\n"
            "  google_fonts: 8.2.1\n"
            "  widgetbook: 3.25.0\n"
            "  widgetbook_annotation: 3.11.0\n"
            "dev_dependencies:\n"
            "  build_runner: 2.15.1\n"
            "  flutter_lints: 6.0.0\n"
            "  flutter_test:\n"
            "    sdk: flutter\n"
            "  flutter_localizations:\n"
            "    sdk: flutter\n"
            "  widgetbook_generator: 3.24.0\n",
            encoding="utf-8",
        )
        design_system_api = self.catalog_root / "lib" / "design_system.dart"
        design_system_api.write_text(
            "export 'src/widgets/example.dart' show Example;\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "widgets" / "example.dart").write_text(
            "class Example extends StatelessWidget {}\n"
            "@widgetbook.UseCase(name: 'Default', type: Example)\n"
            "Widget exampleUseCase(context) => Example();\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "catalog.dart").write_text(
            "export 'src/catalog/design_system_catalog_app.dart';\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "catalog" / "design_system_catalog_app.dart").write_text(
            "@widgetbook.App()\nclass DesignSystemCatalogApp {}\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "foundations").mkdir(parents=True)
        (self.catalog_root / "lib" / "src" / "foundations" / "theme.dart").write_text(
            "import 'package:google_fonts/google_fonts.dart';\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "catalog" / "design_system_catalog_app.directories.g.dart").write_text(
            "// GENERATED CODE - DO NOT MODIFY BY HAND\n",
            encoding="utf-8",
        )

    def test_valid_structure_and_dependencies_pass(self) -> None:
        self._write("ui/inventory/widgets/page.dart", "import 'package:fl_app/ui/core/ui/frame.dart';\n")
        self._write("data/inventory/repository.dart", "import 'package:fl_app/domain/inventory/model.dart';\n")
        self._write_fixed_routing()

        self.assertEqual(validator.validate_structure(self.app_lib), [])
        self.assertEqual(validator.validate_import_boundaries(self.app_lib), [])
        self.assertEqual(validator.validate_measurement_boundary(self.app_lib), [])
        self.assertEqual(validator.validate_workspace(self.root), [])
        self.assertEqual(validator.validate_design_system_catalog(self.root), [])
        self.assertEqual(validator.validate_code_generation(self.app_lib), [])

    def test_rejects_workspace_test_member_missing_from_test_umbrella(self) -> None:
        root_pubspec = self.root / "pubspec.yaml"
        root_pubspec.write_text(
            root_pubspec.read_text(encoding="utf-8") + "  - packages/new_package\n",
            encoding="utf-8",
        )
        package = self.root / "packages" / "new_package"
        (package / "test").mkdir(parents=True)
        (package / "pubspec.yaml").write_text(
            "name: new_package\nresolution: workspace\n",
            encoding="utf-8",
        )
        (package / "test" / "fixture_test.dart").write_text("void main() {}\n", encoding="utf-8")

        errors = validator.validate_workspace(self.root)

        self.assertIn(
            "mise.toml: workspace member packages/new_package has tests but no owning test task",
            errors,
        )

    def test_accepts_root_app_test_and_generation_ownership(self) -> None:
        root_pubspec = self.root / "pubspec.yaml"
        root_pubspec.write_text(
            root_pubspec.read_text(encoding="utf-8")
            + "dev_dependencies:\n"
            "  build_runner: 2.0.0\n",
            encoding="utf-8",
        )
        root_test = self.root / "test"
        root_test.mkdir()
        (root_test / "app_test.dart").write_text("void main() {}\n", encoding="utf-8")
        generation_tool = self.root / "tooling" / "dart" / "check_dart_generation.dart"
        generation_tool.parent.mkdir(parents=True)
        generation_tool.write_text("// invokes build_runner\n", encoding="utf-8")
        mise = self.root / "mise.toml"
        mise.write_text(
            '[tasks."generate:dart"]\n'
            'run = "dart run tooling/dart/check_dart_generation.dart . packages/design_system"\n'
            '[tasks."generate:dart:check"]\n'
            'run = "dart run tooling/dart/check_dart_generation.dart --check . packages/design_system"\n'
            '[tasks."test:business-app"]\n'
            'dir = "{{config_root}}"\n'
            'run = "flutter test"\n'
            "[tasks.test]\n"
            'run = ["mise run test:business-app"]\n',
            encoding="utf-8",
        )

        self.assertEqual(validator.validate_workspace(self.root), [])

    def test_rejects_missing_root_app_ownership(self) -> None:
        root_pubspec = self.root / "pubspec.yaml"
        root_pubspec.write_text(
            root_pubspec.read_text(encoding="utf-8")
            + "dev_dependencies:\n"
            "  build_runner: 2.0.0\n",
            encoding="utf-8",
        )
        root_test = self.root / "test"
        root_test.mkdir()
        (root_test / "app_test.dart").write_text("void main() {}\n", encoding="utf-8")

        errors = validator.validate_workspace(self.root)

        self.assertIn(
            "mise.toml: root package has tests but no owning test task",
            errors,
        )
        self.assertIn(
            "mise.toml: build_runner root package has no owning generation task",
            errors,
        )
        self.assertIn(
            "mise.toml: build_runner root package has no owning generation check task",
            errors,
        )

    def test_rejects_discovered_package_missing_from_workspace(self) -> None:
        package = self.root / "packages" / "forgotten_package"
        package.mkdir(parents=True)
        (package / "pubspec.yaml").write_text(
            "name: forgotten_package\nresolution: workspace\n",
            encoding="utf-8",
        )

        errors = validator.validate_workspace(self.root)

        self.assertIn(
            "pubspec.yaml: discovered Dart package packages/forgotten_package is missing from workspace",
            errors,
        )

    def test_rejects_build_runner_member_missing_from_generation_tasks(self) -> None:
        root_pubspec = self.root / "pubspec.yaml"
        root_pubspec.write_text(
            root_pubspec.read_text(encoding="utf-8") + "  - packages/generated_package\n",
            encoding="utf-8",
        )
        package = self.root / "packages" / "generated_package"
        package.mkdir(parents=True)
        (package / "pubspec.yaml").write_text(
            "name: generated_package\n"
            "resolution: workspace\n"
            "dev_dependencies:\n"
            "  build_runner: 2.0.0\n",
            encoding="utf-8",
        )

        errors = validator.validate_workspace(self.root)

        self.assertIn(
            "mise.toml: build_runner workspace member packages/generated_package has no owning generation task",
            errors,
        )
        self.assertIn(
            "mise.toml: build_runner workspace member packages/generated_package has no owning generation check task",
            errors,
        )

    def test_accepts_build_runner_member_with_dedicated_generation_tasks(self) -> None:
        api_pubspec = self.root / "packages" / "api_client" / "pubspec.yaml"
        api_pubspec.write_text(
            api_pubspec.read_text(encoding="utf-8")
            + "dev_dependencies:\n"
            "  build_runner: 2.0.0\n",
            encoding="utf-8",
        )
        mise = self.root / "mise.toml"
        mise.write_text(
            mise.read_text(encoding="utf-8")
            + '[tasks."api:client:generate"]\n'
            'run = "dart run build_runner build packages/api_client"\n'
            + '[tasks."api:client:generate:check"]\n'
            'run = "python check.py packages/api_client"\n',
            encoding="utf-8",
        )

        self.assertEqual(validator.validate_workspace(self.root), [])

    def test_rejects_generation_ownership_declared_only_in_description(self) -> None:
        api_pubspec = self.root / "packages" / "api_client" / "pubspec.yaml"
        api_pubspec.write_text(
            api_pubspec.read_text(encoding="utf-8")
            + "dev_dependencies:\n"
            "  build_runner: 2.0.0\n",
            encoding="utf-8",
        )
        mise = self.root / "mise.toml"
        mise.write_text(
            mise.read_text(encoding="utf-8")
            + '[tasks."api:client:generate"]\n'
            'description = "Generate packages/api_client with build_runner"\n'
            'run = "dart run unrelated.dart"\n'
            + '[tasks."api:client:generate:check"]\n'
            'description = "Check packages/api_client"\n'
            'run = "python unrelated.py"\n',
            encoding="utf-8",
        )

        errors = validator.validate_workspace(self.root)

        self.assertIn(
            "mise.toml: build_runner workspace member packages/api_client has no owning generation task",
            errors,
        )
        self.assertIn(
            "mise.toml: build_runner workspace member packages/api_client has no owning generation check task",
            errors,
        )

    def test_rejects_catalog_business_dependency(self) -> None:
        pubspec_path = self.catalog_root / "pubspec.yaml"
        pubspec_path.write_text(
            pubspec_path.read_text(encoding="utf-8")
            + "  flutter_riverpod: 3.0.0\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "catalog.dart").write_text(
            "import 'package:fl_app/app/app.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 2)
        self.assertTrue(any("flutter_riverpod" in error for error in errors))
        self.assertTrue(any("package:fl_app/app/app.dart" in error for error in errors))

    def test_rejects_visual_dependencies_outside_their_owned_paths(self) -> None:
        (self.catalog_root / "lib" / "src" / "widgets" / "font_leak.dart").write_text(
            "import 'package:google_fonts/google_fonts.dart';\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "foundations" / "localization_leak.dart").write_text(
            "import 'package:flutter_localizations/flutter_localizations.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 2)
        self.assertTrue(any("font_leak.dart" in error and "google_fonts" in error for error in errors))
        self.assertTrue(any("localization_leak.dart" in error and "flutter_localizations" in error for error in errors))

    def test_rejects_public_widget_missing_colocated_use_case(self) -> None:
        (self.catalog_root / "lib" / "src" / "widgets" / "example.dart").write_text(
            "class Example extends StatelessWidget {}\n"
            "@widgetbook.UseCase(name: 'Default', type: Example)\n"
            "Widget exampleUseCase(context) => Example();\n"
            "class NewBanner extends StatelessWidget {}\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertTrue(any("NewBanner must declare its @widgetbook.UseCase in the same source" in error for error in errors))

    def test_rejects_catalog_export_from_production_entrypoint(self) -> None:
        (self.catalog_root / "lib" / "design_system.dart").write_text(
            "export 'src/catalog/design_system_catalog_app.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertIn("production API must not export catalog sources", errors[0])

    def test_rejects_design_system_export_without_show_list(self) -> None:
        (self.catalog_root / "lib" / "design_system.dart").write_text(
            "export 'src/widgets/example.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertIn("must use an explicit show list", errors[0])

    def test_rejects_flutter_test_import_from_catalog_runtime_library(self) -> None:
        (self.catalog_root / "lib" / "runtime.dart").write_text(
            "import 'package:flutter_test/flutter_test.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertIn("design system must not import package:flutter_test/flutter_test.dart", errors[0])

    def test_rejects_unowned_directory_and_missing_composition_file(self) -> None:
        (self.app_lib / "providers").mkdir()
        (self.app_lib / "bootstrap" / "bootstrap.dart").unlink()

        errors = validator.validate_structure(self.app_lib)

        self.assertIn(
            "lib/providers: top-level directory is not part of the agreed structure",
            errors,
        )
        self.assertIn("lib/bootstrap/bootstrap.dart: required architecture file is missing", errors)

    def test_rejects_layer_and_feature_imports(self) -> None:
        self._write("data/inventory/repository.dart", "import 'package:fl_app/app/providers/repository.dart';\n")
        self._write("ui/inventory/page.dart", "import 'package:fl_app/ui/workflow/page.dart';\n")
        self._write("ui/menu/page.dart", "import 'package:fl_app/data/session/repository.dart';\n")

        errors = validator.validate_import_boundaries(self.app_lib)

        self.assertEqual(len(errors), 3)
        self.assertTrue(any("data must not import" in error for error in errors))
        self.assertTrue(any("must not import feature workflow" in error for error in errors))
        self.assertTrue(any("UI must depend on an abstract provider" in error for error in errors))

    def test_rejects_widgetbook_import_from_application_code(self) -> None:
        self._write(
            "ui/menu/page.dart",
            "import 'package:widgetbook/widgetbook.dart';\n"
            "// import 'package:widgetbook_annotation/widgetbook_annotation.dart';\n",
        )

        errors = validator.validate_import_boundaries(self.app_lib)

        self.assertEqual(
            errors,
            ["ui/menu/page.dart: application must not import package:widgetbook/widgetbook.dart"],
        )

    def test_rejects_measurement_import_from_normal_application(self) -> None:
        self._write(
            "app/app.dart",
            "import 'package:fl_app/measurement/http_performance_profile.dart';\n",
        )

        errors = validator.validate_measurement_boundary(self.app_lib)

        self.assertEqual(len(errors), 1)
        self.assertIn("must not root the opt-in measurement graph", errors[0])

    def test_rejects_incomplete_measurement_composition_root(self) -> None:
        self._write("measurement_main.dart", "void main() {}\n")

        errors = validator.validate_measurement_boundary(self.app_lib)

        self.assertEqual(len(errors), 3)
        self.assertTrue(any("ENABLE_HTTP_MEASUREMENT" in error for error in errors))

    def test_allows_design_system_icon_button(self) -> None:
        self._write(
            "ui/inventory/widgets/page.dart",
            "ds.IconButton(onPressed: null, icon: icon);\n",
        )

        errors = validator.validate_ui_primitives(self.app_lib)

        self.assertEqual(errors, [])

    def test_rejects_raw_operation_and_feedback_primitives(self) -> None:
        self._write(
            "ui/inventory/widgets/page.dart",
            "IconButton(onPressed: null, icon: icon);\n"
            "showDialog<bool>(context: context, builder: builder);\n",
        )

        errors = validator.validate_ui_primitives(self.app_lib)

        self.assertEqual(len(errors), 2)
        self.assertTrue(any("ds.IconButton" in error for error in errors))
        self.assertTrue(any("typed UiEffect" in error for error in errors))

    def test_rejects_direct_ui_navigation(self) -> None:
        self._write("ui/menu/page.dart", "void open(context) => context.push('/unsafe');\n")

        errors = validator.validate_ui_primitives(self.app_lib)

        self.assertEqual(len(errors), 1)
        self.assertIn("NavigationIntent", errors[0])

    def test_rejects_automation_ids_outside_catalog_and_raw_semantics_identifiers(self) -> None:
        self._write(
            "ui/inventory/page.dart",
            "const id = AutomationId('inventory.runtime');\n"
            "final widget = Semantics(identifier: 'inventory.raw');\n",
        )

        errors = validator.validate_automation_ids(self.app_lib)

        self.assertEqual(len(errors), 2)
        self.assertTrue(any("must be declared" in error for error in errors))
        self.assertTrue(any("typed application automation catalog" in error for error in errors))

    def test_allows_typed_automation_catalog_and_catalog_references(self) -> None:
        self._write(
            "ui/core/automation/automation_ids.dart",
            "const action = AutomationId('inventory.action');\n",
        )
        self._write(
            "ui/inventory/page.dart",
            "final widget = Semantics(identifier: InventoryAutomationIds.action.value);\n",
        )

        self.assertEqual(validator.validate_automation_ids(self.app_lib), [])

    def test_rejects_handwritten_providers_and_view_models(self) -> None:
        self._write(
            "ui/inventory/view_models/inventory_view_model.dart",
            "final inventoryProvider = NotifierProvider(InventoryViewModel.new);\n"
            "class InventoryViewModel {}\n"
            "class InventoryState {}\n",
        )
        self._write_fixed_routing()

        errors = validator.validate_code_generation(self.app_lib)

        self.assertTrue(any("handwritten Riverpod provider" in error for error in errors))
        self.assertTrue(any("must use @riverpod" in error for error in errors))
        self.assertTrue(any("must use @freezed" in error for error in errors))

    def test_rejects_missing_generated_outputs_and_fixed_route_generation(self) -> None:
        self._write(
            "ui/inventory/view_models/inventory_view_model.dart",
            "part 'inventory_view_model.g.dart';\n"
            "part 'inventory_view_model.freezed.dart';\n"
            "@freezed\nclass InventoryState {}\n"
            "@riverpod\nclass InventoryViewModel extends _$InventoryViewModel {}\n",
        )

        errors = validator.validate_code_generation(self.app_lib)

        self.assertTrue(any("generated Riverpod output" in error for error in errors))
        self.assertTrue(any("generated Freezed output" in error for error in errors))
        self.assertTrue(any("fixed application routes" in error for error in errors))

    def test_validates_adr_placement_template_and_required_sections(self) -> None:
        adr_directory = self.root / "docs" / "adr"
        adr_directory.mkdir(parents=True)
        (adr_directory / "template.md").write_text("# ADR NNNN: title\n", encoding="utf-8")
        (adr_directory / "0001-valid-decision.md").write_text(
            "# ADR 0001: Valid decision\n\n"
            "- Status: Accepted\n"
            "- Date: 2026-07-20\n\n"
            "## 文脈\ncontext\n\n"
            "## 決定\ndecision\n\n"
            "## 却下案\nalternative\n\n"
            "## 帰結\nconsequence\n\n"
            "## 検証\nverification\n\n"
            "## 再評価条件\ncondition\n",
            encoding="utf-8",
        )

        self.assertEqual(validator.validate_adrs(self.root), [])

        (self.root / "docs" / "0002-misplaced-decision.md").write_text("# ADR 0002: misplaced\n", encoding="utf-8")
        (adr_directory / "template.md").unlink()

        errors = validator.validate_adrs(self.root)
        self.assertTrue(any("template is missing" in error for error in errors))
        self.assertTrue(any("must be placed in docs/adr" in error for error in errors))

    def _write(self, relative: str, content: str) -> None:
        path = self.app_lib / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")

    def _write_fixed_routing(self) -> None:
        annotations = "\n".join(
            f"@TypedGoRoute<{route_type}>(path: '/{route_type}')\nclass {route_type} {{}}"
            for route_type in sorted(validator.REQUIRED_FIXED_ROUTE_TYPES)
        )
        self._write("routing/fixed_routes.dart", f"part 'fixed_routes.g.dart';\n{annotations}\n")
        self._write("routing/fixed_routes.g.dart", "// generated\n")
        self._write(
            "routing/app_router.dart",
            "final router = GoRouter.routingConfig(routes: [...$appRoutes]);\n",
        )


if __name__ == "__main__":
    unittest.main()
