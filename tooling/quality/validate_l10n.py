#!/usr/bin/env python3
"""Validate ARB parity and fail when generated localization Dart is stale."""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "apps" / "business_app"
ARB_DIR = APP / "lib" / "l10n"
PLACEHOLDER = re.compile(r"\{([A-Za-z][A-Za-z0-9_]*)(?:[,}])")


def messages(document: dict[str, object]) -> set[str]:
    return {key for key in document if not key.startswith("@")}


def placeholders(document: dict[str, object], key: str) -> set[str]:
    value = document.get(key)
    if not isinstance(value, str):
        return set()
    return set(PLACEHOLDER.findall(value))


def metadata_placeholders(document: dict[str, object], key: str) -> set[str]:
    metadata = document.get(f"@{key}")
    if not isinstance(metadata, dict):
        return set()
    values = metadata.get("placeholders", {})
    return set(values) if isinstance(values, dict) else set()


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main() -> int:
    errors: list[str] = []
    arb_paths = sorted(ARB_DIR.glob("app_*.arb"))
    documents = {path.name: json.loads(path.read_text(encoding="utf-8")) for path in arb_paths}
    template = documents.get("app_en.arb")
    if template is None:
        print("app_en.arb is missing", file=sys.stderr)
        return 1

    template_keys = messages(template)
    for name, document in documents.items():
        locale = document.get("@@locale")
        expected_locale = Path(name).stem.removeprefix("app_")
        if locale != expected_locale:
            errors.append(f"{name}: @@locale must be {expected_locale!r}, got {locale!r}")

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
                errors.append(
                    f"{name}: {key} placeholders differ: expected {sorted(expected)}, got {sorted(actual)}"
                )
            if declared != actual:
                errors.append(
                    f"{name}: @{key}.placeholders differs from the message: "
                    f"declared {sorted(declared)}, used {sorted(actual)}"
                )

    generated = sorted(ARB_DIR.glob("app_localizations*.dart"))
    before = {path: digest(path) for path in generated}
    result = subprocess.run(["flutter", "gen-l10n"], cwd=APP, check=False)
    if result.returncode != 0:
        errors.append("flutter gen-l10n failed")
    after_paths = sorted(ARB_DIR.glob("app_localizations*.dart"))
    after = {path: digest(path) for path in after_paths}
    if before != after:
        errors.append("generated localization Dart was stale; review and keep the regenerated files")

    if errors:
        for error in errors:
            print(f"l10n validation: {error}", file=sys.stderr)
        return 1
    print(f"Localization validation passed: {len(template_keys)} messages across {len(documents)} locales.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
