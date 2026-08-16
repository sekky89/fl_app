import { describe, expect, test } from "bun:test";
import { mkdirSync, mkdtempSync, rmSync, unlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

import { EXPECTED_AGENT_WIRING, validateAgentWiring, validateReferences } from "../../src/codex/validate";

const writeValidFixture = (root: string): void => {
  const skillsRoot = join(root, ".agents", "skills");
  const agentsRoot = join(root, ".codex", "agents");
  mkdirSync(agentsRoot, { recursive: true });
  const guidanceParts = Object.entries(EXPECTED_AGENT_WIRING).map(([agentName, [skillName, sandboxMode]]) => {
    const skillRoot = join(skillsRoot, skillName);
    mkdirSync(join(skillRoot, "agents"), { recursive: true });
    writeFileSync(join(skillRoot, "SKILL.md"), `---\nname: ${skillName}\ndescription: Fixture skill.\n---\n`, "utf8");
    writeFileSync(
      join(skillRoot, "agents", "openai.yaml"),
      [
        "interface:",
        `  display_name: "${skillName}"`,
        '  short_description: "Fixture description with enough characters"',
        `  default_prompt: "Use $${skillName} for this fixture."`,
        "",
      ].join("\n"),
      "utf8",
    );
    writeFileSync(
      join(agentsRoot, `${agentName}.toml`),
      [
        `name = "${agentName}"`,
        'description = "Fixture agent"',
        `sandbox_mode = "${sandboxMode}"`,
        `developer_instructions = "Use $${skillName}."`,
        "",
      ].join("\n"),
      "utf8",
    );
    return `Use $${skillName} with \`${agentName}\`.`;
  });
  writeFileSync(join(root, "AGENTS.md"), guidanceParts.join("\n"), "utf8");
};

const withFixture = (run: (root: string) => void): void => {
  const root = mkdtempSync(join(tmpdir(), "codex-validator-"));
  try {
    writeValidFixture(root);
    run(root);
  } finally {
    rmSync(root, { force: true, recursive: true });
  }
};

describe("Codex validator", () => {
  test("valid role wiring passes", () =>
    withFixture((root) => {
      expect(validateReferences(root)).toEqual([]);
      expect(validateAgentWiring(root)).toEqual([]);
    }));

  test("missing AGENTS guidance is reported without crashing", () =>
    withFixture((root) => {
      unlinkSync(join(root, "AGENTS.md"));
      expect(validateReferences(root)).toEqual(["AGENTS.md: file is missing"]);
    }));

  test("wrong role skill and sandbox are reported", () =>
    withFixture((root) => {
      const architect = join(root, ".codex", "agents", "architect.toml");
      writeFileSync(
        architect,
        [
          'name = "architect"',
          'description = "fixture"',
          'sandbox_mode = "workspace-write"',
          'developer_instructions = "Use $review-flutter-change."',
          "",
        ].join("\n"),
        "utf8",
      );
      const errors = validateAgentWiring(root);
      expect(errors).toContain(".codex/agents/architect.toml: must reference $review-flutter-architecture");
      expect(errors).toContain(".codex/agents/architect.toml: sandbox_mode must be read-only for architect");
    }));
});
