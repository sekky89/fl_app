# /// script
# requires-python = ">=3.14,<3.15"
# dependencies = ["PyYAML==6.0.3"]
# ///

from __future__ import annotations

import re
import sys
import tomllib
from pathlib import Path
from typing import Any

import yaml


ROOT = Path(__file__).resolve().parents[2]
SKILLS_ROOT = ROOT / ".agents" / "skills"
CODEX_ROOT = ROOT / ".codex"
SKILL_NAME_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
FRONTMATTER_PATTERN = re.compile(r"^---\n(.*?)\n---", re.DOTALL)


def load_yaml_mapping(path: Path, content: str) -> tuple[dict[str, Any] | None, list[str]]:
    try:
        value = yaml.safe_load(content)
    except yaml.YAMLError as error:
        return None, [f"{path.relative_to(ROOT)}: invalid YAML: {error}"]
    if not isinstance(value, dict):
        return None, [f"{path.relative_to(ROOT)}: expected a YAML mapping"]
    return value, []


def validate_skill(skill_dir: Path) -> list[str]:
    errors: list[str] = []
    skill_file = skill_dir / "SKILL.md"
    if not skill_file.is_file():
        return [f"{skill_file.relative_to(ROOT)}: file is missing"]

    match = FRONTMATTER_PATTERN.match(skill_file.read_text(encoding="utf-8"))
    if match is None:
        return [f"{skill_file.relative_to(ROOT)}: invalid YAML frontmatter"]

    frontmatter, yaml_errors = load_yaml_mapping(skill_file, match.group(1))
    errors.extend(yaml_errors)
    if frontmatter is None:
        return errors

    unexpected = set(frontmatter) - {"name", "description"}
    if unexpected:
        errors.append(f"{skill_file.relative_to(ROOT)}: unexpected frontmatter keys: {sorted(unexpected)}")

    name = frontmatter.get("name")
    description = frontmatter.get("description")
    if not isinstance(name, str) or not SKILL_NAME_PATTERN.fullmatch(name) or len(name) > 64:
        errors.append(f"{skill_file.relative_to(ROOT)}: name must be hyphen-case and at most 64 characters")
    elif name != skill_dir.name:
        errors.append(f"{skill_file.relative_to(ROOT)}: name must match its directory")
    if not isinstance(description, str) or not description.strip() or len(description) > 1024:
        errors.append(f"{skill_file.relative_to(ROOT)}: description must contain at most 1024 characters")

    metadata_file = skill_dir / "agents" / "openai.yaml"
    if not metadata_file.is_file():
        return errors + [f"{metadata_file.relative_to(ROOT)}: file is missing"]

    metadata, yaml_errors = load_yaml_mapping(metadata_file, metadata_file.read_text(encoding="utf-8"))
    errors.extend(yaml_errors)
    if metadata is None:
        return errors

    interface = metadata.get("interface")
    if not isinstance(interface, dict):
        return errors + [f"{metadata_file.relative_to(ROOT)}: interface must be a mapping"]

    for key in ("display_name", "short_description", "default_prompt"):
        if not isinstance(interface.get(key), str) or not interface[key].strip():
            errors.append(f"{metadata_file.relative_to(ROOT)}: interface.{key} must be a non-empty string")

    short_description = interface.get("short_description")
    if isinstance(short_description, str) and not 25 <= len(short_description) <= 64:
        errors.append(f"{metadata_file.relative_to(ROOT)}: short_description must contain 25-64 characters")
    default_prompt = interface.get("default_prompt")
    if isinstance(name, str) and isinstance(default_prompt, str) and f"${name}" not in default_prompt:
        errors.append(f"{metadata_file.relative_to(ROOT)}: default_prompt must mention ${name}")
    return errors


def validate_toml() -> list[str]:
    errors: list[str] = []
    for path in sorted(CODEX_ROOT.rglob("*.toml")):
        try:
            tomllib.loads(path.read_text(encoding="utf-8"))
        except tomllib.TOMLDecodeError as error:
            errors.append(f"{path.relative_to(ROOT)}: invalid TOML: {error}")
    return errors


def main() -> int:
    errors: list[str] = []
    if not SKILLS_ROOT.is_dir():
        errors.append(f"{SKILLS_ROOT.relative_to(ROOT)}: directory is missing")
    else:
        for skill_dir in sorted(path for path in SKILLS_ROOT.iterdir() if path.is_dir()):
            errors.extend(validate_skill(skill_dir))
    errors.extend(validate_toml())

    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1

    print("Codex skills and configuration are valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
