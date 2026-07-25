#!/usr/bin/env python3
"""Validate ARB, l10n.yaml, and native locale configuration parity."""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "apps" / "business_app"
PLACEHOLDER = re.compile(r"\{([A-Za-z][A-Za-z0-9_]*)(?:[,}])")


def messages(document: dict[str, object]) -> set[str]:
    return {key for key in document if not key.startswith("@")}


def placeholders(document: dict[str, object], key: str) -> set[str]:
    value = document.get(key)
    return set(PLACEHOLDER.findall(value)) if isinstance(value, str) else set()


def metadata_placeholders(document: dict[str, object], key: str) -> set[str]:
    metadata = document.get(f"@{key}")
    if not isinstance(metadata, dict):
        return set()
    values = metadata.get("placeholders", {})
    return set(values) if isinstance(values, dict) else set()


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def yaml_scalar(source: str, key: str) -> str | None:
    match = re.search(rf"^{re.escape(key)}:\s*([^#\r\n]+)", source, re.MULTILINE)
    return match.group(1).strip().strip("'\"") if match is not None else None


def normalize_locale(value: str) -> str:
    return value.replace("_", "-")


def android_resource_locale(directory_name: str) -> str | None:
    if directory_name.startswith("values-b+"):
        return "-".join(directory_name.removeprefix("values-b+").split("+"))
    match = re.fullmatch(r"values-([a-z]{2,3})(?:-r([A-Z]{2}))?", directory_name)
    if match is None:
        return None
    language, region = match.groups()
    return language if region is None else f"{language}-{region}"


def ios_string_values(path: Path) -> dict[str, str]:
    source = path.read_text(encoding="utf-8")
    return {
        key: value
        for key, value in re.findall(
            r'^\s*"([^"]+)"\s*=\s*"([^"]*)"\s*;',
            source,
            re.MULTILINE,
        )
    }


def android_string_values(path: Path) -> dict[str, str]:
    root = ET.parse(path).getroot()
    return {
        name: "".join(element.itertext()).strip()
        for element in root.findall("string")
        if (name := element.get("name")) is not None
    }


def validate_native_values(
    documents: dict[str, dict[str, str]],
    *,
    label: str,
    reference: str,
) -> list[str]:
    errors: list[str] = []
    expected = set(documents.get(reference, {}))
    for locale, values in sorted(documents.items()):
        keys = set(values)
        if keys != expected:
            errors.append(
                f"{label} {locale} keys differ from {reference}: "
                f"missing {sorted(expected - keys)}, unexpected {sorted(keys - expected)}"
            )
        empty = sorted(key for key, value in values.items() if not value.strip())
        if empty:
            errors.append(f"{label} {locale} has empty values: {', '.join(empty)}")
    return errors


def validate_sources(app: Path) -> tuple[list[str], int, int]:
    errors: list[str] = []
    l10n_config = app / "l10n.yaml"
    if not l10n_config.is_file():
        return ["l10n.yaml is missing"], 0, 0
    config = l10n_config.read_text(encoding="utf-8")
    arb_directory = app / (yaml_scalar(config, "arb-dir") or "lib/l10n")
    template_name = yaml_scalar(config, "template-arb-file")
    if template_name is None:
        return ["l10n.yaml: template-arb-file is required"], 0, 0

    arb_paths = sorted(arb_directory.glob("app_*.arb"))
    documents = {path.name: json.loads(path.read_text(encoding="utf-8")) for path in arb_paths}
    template = documents.get(template_name)
    if template is None:
        return [f"l10n.yaml template ARB is missing: {template_name}"], 0, len(documents)

    template_keys = messages(template)
    locales: set[str] = set()
    for name, document in documents.items():
        filename_locale = normalize_locale(Path(name).stem.removeprefix("app_"))
        declared_locale = document.get("@@locale")
        normalized_declared = normalize_locale(declared_locale) if isinstance(declared_locale, str) else declared_locale
        if normalized_declared != filename_locale:
            errors.append(f"{name}: @@locale must be {filename_locale!r}, got {declared_locale!r}")
        locales.add(filename_locale)

        current_keys = messages(document)
        missing = sorted(template_keys - current_keys)
        extra = sorted(current_keys - template_keys)
        if missing:
            errors.append(f"{name}: missing messages: {', '.join(missing)}")
        if extra:
            errors.append(f"{name}: unexpected messages: {', '.join(extra)}")
        for key in sorted(template_keys & current_keys):
            value = document[key]
            if not isinstance(value, str) or not value.strip():
                errors.append(f"{name}: {key} must be a non-empty string")
                continue
            actual = placeholders(document, key)
            expected = placeholders(template, key)
            declared = metadata_placeholders(document, key)
            if actual != expected:
                errors.append(f"{name}: {key} placeholders differ: expected {sorted(expected)}, got {sorted(actual)}")
            if declared != actual:
                errors.append(
                    f"{name}: @{key}.placeholders differs from the message: "
                    f"declared {sorted(declared)}, used {sorted(actual)}"
                )

    project_path = app / "ios" / "Runner.xcodeproj" / "project.pbxproj"
    if not project_path.is_file():
        errors.append("ios/Runner.xcodeproj/project.pbxproj is missing")
        development_region = None
        known_regions: set[str] = set()
    else:
        project = project_path.read_text(encoding="utf-8")
        development_match = re.search(r"\bdevelopmentRegion\s*=\s*([^;]+);", project)
        development_region = normalize_locale(development_match.group(1).strip()) if development_match else None
        regions_match = re.search(r"\bknownRegions\s*=\s*\((?P<body>.*?)\);", project, re.DOTALL)
        known_regions = (
            {
                normalize_locale(value.strip().strip('"'))
                for value in regions_match.group("body").split(",")
                if value.strip() and value.strip().strip('"') != "Base"
            }
            if regions_match
            else set()
        )
        if known_regions != locales:
            errors.append(f"iOS knownRegions differ: expected {sorted(locales)}, got {sorted(known_regions)}")

    ios_documents = {
        normalize_locale(path.parent.name.removesuffix(".lproj")): ios_string_values(path)
        for path in sorted((app / "ios" / "Runner").glob("*.lproj/InfoPlist.strings"))
    }
    ios_locales = set(ios_documents)
    if ios_locales != locales:
        errors.append(f"iOS InfoPlist.strings locales differ: expected {sorted(locales)}, got {sorted(ios_locales)}")
    if development_region is not None:
        errors.extend(
            validate_native_values(
                ios_documents,
                label="iOS InfoPlist.strings",
                reference=development_region,
            )
        )

    android_res = app / "android" / "app" / "src" / "main" / "res"
    default_strings = android_res / "values" / "strings.xml"
    if not default_strings.is_file():
        errors.append("Android default values/strings.xml is missing")
    localized_android = {
        locale: android_string_values(path)
        for path in android_res.glob("values-*/strings.xml")
        if (locale := android_resource_locale(path.parent.name)) is not None
    }
    android_locales = set(localized_android) | ({development_region} if development_region else set())
    if android_locales != locales:
        errors.append(f"Android strings.xml locales differ: expected {sorted(locales)}, got {sorted(android_locales)}")
    if default_strings.is_file() and development_region is not None:
        android_documents = {
            development_region: android_string_values(default_strings),
            **localized_android,
        }
        errors.extend(
            validate_native_values(
                android_documents,
                label="Android strings.xml",
                reference=development_region,
            )
        )

    return errors, len(template_keys), len(documents)


def main() -> int:
    errors, message_count, locale_count = validate_sources(APP)
    config = (APP / "l10n.yaml").read_text(encoding="utf-8") if (APP / "l10n.yaml").is_file() else ""
    arb_directory = APP / (yaml_scalar(config, "arb-dir") or "lib/l10n")
    generated = sorted(arb_directory.glob("app_localizations*.dart"))
    before = {path: digest(path) for path in generated}
    result = subprocess.run(["flutter", "gen-l10n"], cwd=APP, check=False)
    if result.returncode != 0:
        errors.append("flutter gen-l10n failed")
    after_paths = sorted(arb_directory.glob("app_localizations*.dart"))
    after = {path: digest(path) for path in after_paths}
    if before != after:
        errors.append("generated localization Dart was stale; review and keep the regenerated files")

    if errors:
        for error in errors:
            print(f"l10n validation: {error}", file=sys.stderr)
        return 1
    print(f"Localization validation passed: {message_count} messages across {locale_count} locales.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
