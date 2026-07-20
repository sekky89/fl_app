#!/usr/bin/env python3
"""Write or verify the generated Dart API client's input/output manifest."""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
PACKAGE = ROOT / "packages" / "api_client"
MANIFEST = PACKAGE / ".openapi-generator" / "fieldflow-manifest.json"
INPUTS = [
    ROOT / "openapi" / "openapi.yaml",
    ROOT / "tooling" / "openapi" / "config.yaml",
    ROOT / "tooling" / "openapi" / "generate.dart",
]


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def snapshot() -> dict[str, str]:
    paths = [*INPUTS, *sorted((PACKAGE / "lib").rglob("*.dart"))]
    return {path.relative_to(ROOT).as_posix(): digest(path) for path in paths}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    current = snapshot()
    if args.write:
        MANIFEST.parent.mkdir(parents=True, exist_ok=True)
        MANIFEST.write_text(json.dumps(current, indent=2, sort_keys=True) + "\n", encoding="utf-8")
        print(f"Wrote generated API manifest for {len(current)} files.")
        return 0
    if not MANIFEST.exists():
        print("Generated API manifest is missing; run mise run api:client:generate.", file=sys.stderr)
        return 1
    expected = json.loads(MANIFEST.read_text(encoding="utf-8"))
    if expected == current:
        print(f"Generated Dart API client is synchronized ({len(current)} files).")
        return 0
    changed = sorted(set(expected) | set(current))
    changed = [path for path in changed if expected.get(path) != current.get(path)]
    print("Generated Dart API client is stale; regenerate these inputs/outputs:", file=sys.stderr)
    for path in changed:
        print(f"  {path}", file=sys.stderr)
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
