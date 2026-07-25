from __future__ import annotations

import importlib.util
import json
import tempfile
import unittest
from pathlib import Path


MODULE_PATH = Path(__file__).with_name("validate_l10n.py")
SPEC = importlib.util.spec_from_file_location("l10n_validator", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
validator = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(validator)


class L10nValidatorTest(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary_directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary_directory.cleanup)
        self.app = Path(self.temporary_directory.name)
        (self.app / "lib" / "l10n").mkdir(parents=True)
        (self.app / "l10n.yaml").write_text(
            "arb-dir: lib/l10n\n"
            "template-arb-file: app_ja.arb\n",
            encoding="utf-8",
        )
        for locale in ("ja", "en"):
            (self.app / "lib" / "l10n" / f"app_{locale}.arb").write_text(
                json.dumps({"@@locale": locale, "title": locale}),
                encoding="utf-8",
            )
            ios = self.app / "ios" / "Runner" / f"{locale}.lproj"
            ios.mkdir(parents=True)
            (ios / "InfoPlist.strings").write_text(
                f'"camera_usage" = "{locale} camera";\n',
                encoding="utf-8",
            )
        project = self.app / "ios" / "Runner.xcodeproj"
        project.mkdir(parents=True)
        (project / "project.pbxproj").write_text(
            "developmentRegion = en;\n"
            "knownRegions = (\n"
            "  en,\n"
            "  ja,\n"
            "  Base,\n"
            ");\n",
            encoding="utf-8",
        )
        for directory in ("values", "values-ja"):
            android = self.app / "android" / "app" / "src" / "main" / "res" / directory
            android.mkdir(parents=True)
            (android / "strings.xml").write_text(
                '<resources><string name="camera_usage">camera</string></resources>\n',
                encoding="utf-8",
            )

    def test_uses_l10n_yaml_template_and_accepts_native_locale_parity(self) -> None:
        errors, message_count, locale_count = validator.validate_sources(self.app)

        self.assertEqual(errors, [])
        self.assertEqual(message_count, 1)
        self.assertEqual(locale_count, 2)

    def test_rejects_missing_native_locale(self) -> None:
        (self.app / "android" / "app" / "src" / "main" / "res" / "values-ja" / "strings.xml").unlink()

        errors, _, _ = validator.validate_sources(self.app)

        self.assertTrue(any("Android strings.xml locales differ" in error for error in errors))

    def test_rejects_l10n_template_missing_from_arb_directory(self) -> None:
        (self.app / "l10n.yaml").write_text(
            "arb-dir: lib/l10n\n"
            "template-arb-file: app_fr.arb\n",
            encoding="utf-8",
        )

        errors, _, _ = validator.validate_sources(self.app)

        self.assertEqual(errors, ["l10n.yaml template ARB is missing: app_fr.arb"])

    def test_rejects_missing_ios_native_string_key(self) -> None:
        (self.app / "ios" / "Runner" / "ja.lproj" / "InfoPlist.strings").write_text(
            '"other" = "value";\n',
            encoding="utf-8",
        )

        errors, _, _ = validator.validate_sources(self.app)

        self.assertTrue(any("iOS InfoPlist.strings ja keys differ" in error for error in errors))

    def test_rejects_missing_android_native_string_key(self) -> None:
        (self.app / "android" / "app" / "src" / "main" / "res" / "values-ja" / "strings.xml").write_text(
            "<resources />\n",
            encoding="utf-8",
        )

        errors, _, _ = validator.validate_sources(self.app)

        self.assertTrue(any("Android strings.xml ja keys differ" in error for error in errors))

    def test_rejects_empty_native_string_values(self) -> None:
        (self.app / "ios" / "Runner" / "ja.lproj" / "InfoPlist.strings").write_text(
            '"camera_usage" = "";\n',
            encoding="utf-8",
        )

        errors, _, _ = validator.validate_sources(self.app)

        self.assertTrue(any("iOS InfoPlist.strings ja has empty values" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
