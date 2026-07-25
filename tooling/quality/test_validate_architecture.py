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
        self.catalog_root = self.root / validator.DESIGN_SYSTEM
        (self.catalog_root / "lib" / "src" / "catalog" / "generated").mkdir(parents=True)
        (self.catalog_root / "lib" / "src" / "widgets").mkdir(parents=True)
        (self.catalog_root / "tool").mkdir()
        (self.catalog_root / "pubspec.yaml").write_text(
            "name: design_system\n"
            "resolution: workspace\n"
            "dependencies:\n"
            "  flutter:\n"
            "    sdk: flutter\n"
            "  widgetbook: 3.25.0\n"
            "  widgetbook_annotation: 3.11.0\n"
            "dev_dependencies:\n"
            "  analyzer: 12.1.0\n"
            "  build_runner: 2.15.1\n"
            "  flutter_lints: 6.0.0\n"
            "  flutter_test:\n"
            "    sdk: flutter\n"
            "  widgetbook_generator: 3.24.0\n",
            encoding="utf-8",
        )
        design_system_api = self.catalog_root / "lib" / "design_system.dart"
        design_system_api.write_text(
            "export 'src/widgets/example.dart';\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "widgets" / "example.dart").write_text(
            "class Example extends StatelessWidget {}\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "widgetbook.dart").write_text(
            "void main() {}\n",
            encoding="utf-8",
        )
        (self.catalog_root / "tool" / "generate_catalog_use_cases.dart").write_text(
            "void main() {}\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "catalog" / "design_system_catalog_app.dart").write_text(
            "@widgetbook.App()\nclass DesignSystemCatalogApp {}\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "catalog" / "generated" / "catalog_use_cases.g.dart").write_text(
            "@widgetbook.UseCase(name: 'Default', type: Example)\nWidget fixture(context) => Example();\n",
            encoding="utf-8",
        )
        (self.catalog_root / "lib" / "src" / "catalog" / "manual_catalog_use_cases.dart").write_text(
            "@widgetbook.UseCase(name: 'Meaningful state', type: Example)\n",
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
        self.assertEqual(validator.validate_workspace(self.root), [])
        self.assertEqual(validator.validate_design_system_catalog(self.root), [])
        self.assertEqual(validator.validate_code_generation(self.app_lib), [])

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

    def test_rejects_public_widget_missing_from_generated_catalog(self) -> None:
        (self.catalog_root / "lib" / "src" / "widgets" / "example.dart").write_text(
            "class Example extends StatelessWidget {}\n"
            "class NewBanner extends StatelessWidget {}\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertTrue(any("NewBanner is missing from the catalog" in error for error in errors))

    def test_accepts_public_widget_owned_by_manual_use_case(self) -> None:
        generated = self.catalog_root / "lib" / "src" / "catalog" / "generated" / "catalog_use_cases.g.dart"
        generated.write_text(
            "@widgetbook.UseCase(name: 'Generated', type: Fixture)\n",
            encoding="utf-8",
        )
        manual = self.catalog_root / "lib" / "src" / "catalog" / "manual_catalog_use_cases.dart"
        manual.write_text(
            "@widgetbook.UseCase(name: 'Configured', type: Example)\n",
            encoding="utf-8",
        )

        self.assertEqual(validator.validate_design_system_catalog(self.root), [])

    def test_rejects_catalog_export_from_production_entrypoint(self) -> None:
        (self.catalog_root / "lib" / "design_system.dart").write_text(
            "export 'src/catalog/design_system_catalog_app.dart';\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertIn("production API must not export catalog sources", errors[0])

    def test_reserves_playground_name_for_generated_use_cases(self) -> None:
        (self.catalog_root / "lib" / "src" / "catalog" / "manual_catalog_use_cases.dart").write_text(
            "@widgetbook.UseCase(name: 'Playground', type: Example)\n",
            encoding="utf-8",
        )

        errors = validator.validate_design_system_catalog(self.root)

        self.assertEqual(len(errors), 1)
        self.assertIn("Playground is reserved for generated use cases", errors[0])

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
            "apps/business_app/lib/providers: top-level directory is not part of the agreed structure",
            errors,
        )
        self.assertIn("apps/business_app/lib/bootstrap/bootstrap.dart: required architecture file is missing", errors)

    def test_rejects_layer_and_feature_imports(self) -> None:
        self._write("data/inventory/repository.dart", "import 'package:fl_app/app/providers/repository.dart';\n")
        self._write("ui/inventory/page.dart", "import 'package:fl_app/ui/workflow/page.dart';\n")
        self._write("ui/menu/page.dart", "import 'package:fl_app/data/session/repository.dart';\n")

        errors = validator.validate_import_boundaries(self.app_lib)

        self.assertEqual(len(errors), 3)
        self.assertTrue(any("data must not import" in error for error in errors))
        self.assertTrue(any("must not import feature workflow" in error for error in errors))
        self.assertTrue(any("UI must depend on an abstract provider" in error for error in errors))

    def test_rejects_raw_operation_and_feedback_primitives(self) -> None:
        self._write(
            "ui/inventory/widgets/page.dart",
            "IconButton(onPressed: null, icon: icon);\nshowDialog<bool>(context: context, builder: builder);\n",
        )

        errors = validator.validate_ui_primitives(self.app_lib)

        self.assertEqual(len(errors), 2)
        self.assertTrue(any("AppIconButton" in error for error in errors))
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
