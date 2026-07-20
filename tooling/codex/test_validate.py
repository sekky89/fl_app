# /// script
# requires-python = ">=3.14,<3.15"
# dependencies = ["PyYAML==6.0.3"]
# ///

from __future__ import annotations

import importlib.util
import tempfile
import unittest
from pathlib import Path


MODULE_PATH = Path(__file__).with_name("validate.py")
SPEC = importlib.util.spec_from_file_location("codex_validate", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
validator = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(validator)


class CodexValidatorTest(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary_directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary_directory.cleanup)
        self.root = Path(self.temporary_directory.name)
        self._write_valid_fixture()
        self.previous_paths = (
            validator.ROOT,
            validator.SKILLS_ROOT,
            validator.CODEX_ROOT,
            validator.AGENTS_ROOT,
        )
        validator.ROOT = self.root
        validator.SKILLS_ROOT = self.root / ".agents" / "skills"
        validator.CODEX_ROOT = self.root / ".codex"
        validator.AGENTS_ROOT = validator.CODEX_ROOT / "agents"
        self.addCleanup(self._restore_paths)

    def test_valid_role_wiring_passes(self) -> None:
        self.assertEqual(validator.validate_references(), [])
        self.assertEqual(validator.validate_agent_wiring(), [])

    def test_missing_agents_guidance_is_reported_without_crashing(self) -> None:
        (self.root / "AGENTS.md").unlink()

        self.assertEqual(validator.validate_references(), ["AGENTS.md: file is missing"])

    def test_wrong_role_skill_and_sandbox_are_reported(self) -> None:
        architect = validator.AGENTS_ROOT / "architect.toml"
        architect.write_text(
            'name = "architect"\n'
            'description = "fixture"\n'
            'sandbox_mode = "workspace-write"\n'
            'developer_instructions = "Use $review-flutter-change."\n',
            encoding="utf-8",
        )

        errors = validator.validate_agent_wiring()

        self.assertIn(".codex/agents/architect.toml: must reference $review-flutter-architecture", errors)
        self.assertIn(".codex/agents/architect.toml: sandbox_mode must be read-only for architect", errors)

    def _restore_paths(self) -> None:
        validator.ROOT, validator.SKILLS_ROOT, validator.CODEX_ROOT, validator.AGENTS_ROOT = self.previous_paths

    def _write_valid_fixture(self) -> None:
        skills_root = self.root / ".agents" / "skills"
        agents_root = self.root / ".codex" / "agents"
        agents_root.mkdir(parents=True)
        guidance_parts = []
        for agent_name, (skill_name, sandbox_mode) in validator.EXPECTED_AGENT_WIRING.items():
            skill_root = skills_root / skill_name
            (skill_root / "agents").mkdir(parents=True)
            (skill_root / "SKILL.md").write_text(
                f"---\nname: {skill_name}\ndescription: Fixture skill.\n---\n",
                encoding="utf-8",
            )
            (skill_root / "agents" / "openai.yaml").write_text(
                "interface:\n"
                f'  display_name: "{skill_name}"\n'
                '  short_description: "Fixture description with enough characters"\n'
                f'  default_prompt: "Use ${skill_name} for this fixture."\n',
                encoding="utf-8",
            )
            (agents_root / f"{agent_name}.toml").write_text(
                f'name = "{agent_name}"\n'
                'description = "Fixture agent"\n'
                f'sandbox_mode = "{sandbox_mode}"\n'
                f'developer_instructions = "Use ${skill_name}."\n',
                encoding="utf-8",
            )
            guidance_parts.append(f"Use ${skill_name} with `{agent_name}`.")
        (self.root / "AGENTS.md").write_text("\n".join(guidance_parts), encoding="utf-8")


if __name__ == "__main__":
    unittest.main()
