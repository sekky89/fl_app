import { existsSync, readdirSync, readFileSync, statSync } from "node:fs";
import { basename, dirname, extname, join, relative, resolve, sep } from "node:path";
import { fileURLToPath } from "node:url";

import matter from "gray-matter";
import { parse as parseToml } from "smol-toml";
import { parse as parseYaml } from "yaml";

const SKILL_NAME_PATTERN = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const AGENT_NAME_PATTERN = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const SUPPORTED_SANDBOX_MODES = new Set(["read-only", "workspace-write"]);

export const EXPECTED_AGENT_WIRING = {
  architect: ["review-flutter-architecture", "read-only"],
  implementer: ["develop-flutter-feature", "workspace-write"],
  "quality-reviewer": ["review-flutter-quality", "read-only"],
  reviewer: ["review-flutter-change", "read-only"],
} as const;

type Mapping = Record<string, unknown>;
type LoadResult = readonly [Mapping | undefined, string[]];

const isMapping = (value: unknown): value is Mapping =>
  typeof value === "object" && value !== null && !Array.isArray(value);

const isFile = (path: string): boolean => existsSync(path) && statSync(path).isFile();

const isDirectory = (path: string): boolean => existsSync(path) && statSync(path).isDirectory();

const displayPath = (root: string, path: string): string => relative(root, path).split(sep).join("/");

const errorMessage = (error: unknown): string => (error instanceof Error ? error.message : String(error));

const pythonStringList = (values: string[]): string => `[${values.map((value) => `'${value}'`).join(", ")}]`;

const immediateDirectories = (path: string): string[] =>
  readdirSync(path)
    .map((entry) => join(path, entry))
    .filter(isDirectory)
    .sort();

const immediateTomlFiles = (path: string): string[] =>
  readdirSync(path)
    .filter((entry) => extname(entry) === ".toml")
    .map((entry) => join(path, entry))
    .filter(isFile)
    .sort();

export const loadYamlMapping = (root: string, path: string, content: string): LoadResult => {
  try {
    const value: unknown = parseYaml(content);
    return isMapping(value) ? [value, []] : [undefined, [`${displayPath(root, path)}: expected a YAML mapping`]];
  } catch (error) {
    return [undefined, [`${displayPath(root, path)}: invalid YAML: ${errorMessage(error)}`]];
  }
};

const loadSkillFrontmatter = (root: string, skillFile: string, content: string): LoadResult => {
  if (!matter.test(content)) {
    return [undefined, [`${displayPath(root, skillFile)}: invalid YAML frontmatter`]];
  }
  try {
    const document = matter(content, {
      engines: { yaml: (source) => parseYaml(source) },
      language: "yaml",
    });
    return isMapping(document.data)
      ? [document.data, []]
      : [undefined, [`${displayPath(root, skillFile)}: expected a YAML mapping`]];
  } catch (error) {
    return [undefined, [`${displayPath(root, skillFile)}: invalid YAML: ${errorMessage(error)}`]];
  }
};

export const validateSkill = (root: string, skillDir: string): string[] => {
  const skillFile = join(skillDir, "SKILL.md");
  if (!isFile(skillFile)) {
    return [`${displayPath(root, skillFile)}: file is missing`];
  }

  const [frontmatter, frontmatterErrors] = loadSkillFrontmatter(root, skillFile, readFileSync(skillFile, "utf8"));
  if (frontmatter === undefined) {
    return frontmatterErrors;
  }

  const unexpected = Object.keys(frontmatter)
    .filter((key) => key !== "name" && key !== "description")
    .sort();
  const unexpectedErrors =
    unexpected.length === 0
      ? []
      : [`${displayPath(root, skillFile)}: unexpected frontmatter keys: ${pythonStringList(unexpected)}`];
  const name = frontmatter.name;
  const nameErrors =
    typeof name !== "string" || !SKILL_NAME_PATTERN.test(name) || name.length > 64
      ? [`${displayPath(root, skillFile)}: name must be hyphen-case and at most 64 characters`]
      : name !== basename(skillDir)
        ? [`${displayPath(root, skillFile)}: name must match its directory`]
        : [];
  const description = frontmatter.description;
  const descriptionErrors =
    typeof description !== "string" || description.trim() === "" || description.length > 1024
      ? [`${displayPath(root, skillFile)}: description must contain at most 1024 characters`]
      : [];
  const skillErrors = [...frontmatterErrors, ...unexpectedErrors, ...nameErrors, ...descriptionErrors];

  const metadataFile = join(skillDir, "agents", "openai.yaml");
  if (!isFile(metadataFile)) {
    return [...skillErrors, `${displayPath(root, metadataFile)}: file is missing`];
  }
  const [metadata, metadataErrors] = loadYamlMapping(root, metadataFile, readFileSync(metadataFile, "utf8"));
  if (metadata === undefined) {
    return [...skillErrors, ...metadataErrors];
  }

  const interfaceValue = metadata.interface;
  if (!isMapping(interfaceValue)) {
    return [...skillErrors, ...metadataErrors, `${displayPath(root, metadataFile)}: interface must be a mapping`];
  }

  const requiredInterfaceErrors = ["display_name", "short_description", "default_prompt"].flatMap((key) => {
    const value = interfaceValue[key];
    return typeof value === "string" && value.trim() !== ""
      ? []
      : [`${displayPath(root, metadataFile)}: interface.${key} must be a non-empty string`];
  });
  const shortDescription = interfaceValue.short_description;
  const shortDescriptionErrors =
    typeof shortDescription === "string" && (shortDescription.length < 25 || shortDescription.length > 64)
      ? [`${displayPath(root, metadataFile)}: short_description must contain 25-64 characters`]
      : [];
  const defaultPrompt = interfaceValue.default_prompt;
  const defaultPromptErrors =
    typeof name === "string" && typeof defaultPrompt === "string" && !defaultPrompt.includes(`$${name}`)
      ? [`${displayPath(root, metadataFile)}: default_prompt must mention $${name}`]
      : [];
  return [
    ...skillErrors,
    ...metadataErrors,
    ...requiredInterfaceErrors,
    ...shortDescriptionErrors,
    ...defaultPromptErrors,
  ];
};

export const loadToml = (root: string, path: string): LoadResult => {
  try {
    const value: unknown = parseToml(readFileSync(path, "utf8"));
    return isMapping(value)
      ? [value, []]
      : [undefined, [`${displayPath(root, path)}: invalid TOML: expected a mapping`]];
  } catch (error) {
    return [undefined, [`${displayPath(root, path)}: invalid TOML: ${errorMessage(error)}`]];
  }
};

export const validateAgent = (root: string, path: string): string[] => {
  const [value, loadErrors] = loadToml(root, path);
  if (value === undefined) {
    return loadErrors;
  }
  const requiredErrors = ["name", "description", "developer_instructions"].flatMap((key) => {
    const setting = value[key];
    return typeof setting === "string" && setting.trim() !== ""
      ? []
      : [`${displayPath(root, path)}: ${key} must be a non-empty string`];
  });
  const name = value.name;
  const nameErrors =
    typeof name !== "string"
      ? []
      : !AGENT_NAME_PATTERN.test(name)
        ? [`${displayPath(root, path)}: name must be hyphen-case`]
        : name !== basename(path, ".toml")
          ? [`${displayPath(root, path)}: name must match its filename`]
          : [];
  const sandboxMode = value.sandbox_mode;
  const sandboxErrors =
    typeof sandboxMode === "string" && SUPPORTED_SANDBOX_MODES.has(sandboxMode)
      ? []
      : [
          `${displayPath(root, path)}: sandbox_mode must be one of ${pythonStringList([...SUPPORTED_SANDBOX_MODES].sort())}`,
        ];
  return [...loadErrors, ...requiredErrors, ...nameErrors, ...sandboxErrors];
};

export const validateCodexConfig = (root: string): string[] => {
  const path = join(root, ".codex", "config.toml");
  const [value, loadErrors] = loadToml(root, path);
  if (value === undefined) {
    return loadErrors;
  }
  const agents = value.agents;
  if (!isMapping(agents)) {
    return [...loadErrors, `${displayPath(root, path)}: agents must be a table`];
  }
  const settingErrors = [
    ["max_threads", 1, 16],
    ["max_depth", 1, 4],
  ].flatMap(([key, minimum, maximum]) => {
    const setting = agents[String(key)];
    return typeof setting === "number" &&
      Number.isInteger(setting) &&
      setting >= Number(minimum) &&
      setting <= Number(maximum)
      ? []
      : [`${displayPath(root, path)}: agents.${key} must be an integer from ${minimum} to ${maximum}`];
  });
  return [...loadErrors, ...settingErrors];
};

const captureMatches = (content: string, pattern: RegExp): string[] =>
  [...content.matchAll(pattern)].map((match) => match[1]).filter((value): value is string => value !== undefined);

const referencedSkills = (content: string): Set<string> =>
  new Set(captureMatches(content, /\$([a-z0-9]+(?:-[a-z0-9]+)*)/g));

export const validateReferences = (root: string): string[] => {
  const guidancePath = join(root, "AGENTS.md");
  if (!isFile(guidancePath)) {
    return ["AGENTS.md: file is missing"];
  }
  const skillsRoot = join(root, ".agents", "skills");
  const agentsRoot = join(root, ".codex", "agents");
  if (!isDirectory(skillsRoot) || !isDirectory(agentsRoot)) {
    return [];
  }

  const guidance = readFileSync(guidancePath, "utf8");
  const skillNames = new Set(immediateDirectories(skillsRoot).map((path) => basename(path)));
  const agentNames = new Set(immediateTomlFiles(agentsRoot).map((path) => basename(path, ".toml")));
  const guidanceSkillErrors = [...referencedSkills(guidance)]
    .sort()
    .filter((skillName) => !skillNames.has(skillName))
    .map((skillName) => `AGENTS.md: referenced skill $${skillName} does not exist`);
  const referencedAgentNames = new Set(captureMatches(guidance, /`([a-z0-9]+(?:-[a-z0-9]+)*)`/g));
  const agentReferenceErrors = Object.keys(EXPECTED_AGENT_WIRING).flatMap((agentName) =>
    !referencedAgentNames.has(agentName)
      ? [`AGENTS.md: must reference custom agent ${agentName}`]
      : !agentNames.has(agentName)
        ? [`AGENTS.md: referenced custom agent ${agentName} does not exist`]
        : [],
  );
  const instructionErrors = immediateTomlFiles(agentsRoot).flatMap((path) => {
    const [value] = loadToml(root, path);
    const instructions = value?.developer_instructions;
    return typeof instructions !== "string"
      ? []
      : [...referencedSkills(instructions)]
          .sort()
          .filter((skillName) => !skillNames.has(skillName))
          .map((skillName) => `${displayPath(root, path)}: referenced skill $${skillName} does not exist`);
  });
  return [...guidanceSkillErrors, ...agentReferenceErrors, ...instructionErrors];
};

export const validateAgentWiring = (root: string): string[] => {
  const agentsRoot = join(root, ".codex", "agents");
  return !isDirectory(agentsRoot)
    ? []
    : Object.entries(EXPECTED_AGENT_WIRING).flatMap(([agentName, [expectedSkill, expectedSandbox]]) => {
        const path = join(agentsRoot, `${agentName}.toml`);
        if (!isFile(path)) {
          return [`${displayPath(root, path)}: expected agent is missing`];
        }
        const [value, loadErrors] = loadToml(root, path);
        if (value === undefined) {
          return loadErrors;
        }
        const instructions = value.developer_instructions;
        const skills = typeof instructions === "string" ? referencedSkills(instructions) : new Set<string>();
        const skillErrors = skills.has(expectedSkill)
          ? []
          : [`${displayPath(root, path)}: must reference $${expectedSkill}`];
        const sandboxErrors =
          value.sandbox_mode === expectedSandbox
            ? []
            : [`${displayPath(root, path)}: sandbox_mode must be ${expectedSandbox} for ${agentName}`];
        return [...loadErrors, ...skillErrors, ...sandboxErrors];
      });
};

export const validateProject = (root: string): string[] => {
  const skillsRoot = join(root, ".agents", "skills");
  const agentsRoot = join(root, ".codex", "agents");
  const skillErrors = !isDirectory(skillsRoot)
    ? [`${displayPath(root, skillsRoot)}: directory is missing`]
    : immediateDirectories(skillsRoot).flatMap((skillDir) => validateSkill(root, skillDir));
  const agentErrors = !isDirectory(agentsRoot)
    ? [`${displayPath(root, agentsRoot)}: directory is missing`]
    : immediateTomlFiles(agentsRoot).flatMap((path) => validateAgent(root, path));
  return [
    ...skillErrors,
    ...agentErrors,
    ...validateCodexConfig(root),
    ...validateReferences(root),
    ...validateAgentWiring(root),
  ];
};

export const main = (root: string): number => {
  const errors = validateProject(root);
  if (errors.length > 0) {
    errors.forEach((error) => {
      console.error(`ERROR: ${error}`);
    });
    return 1;
  }
  console.log("Codex skills and configuration are valid.");
  return 0;
};

if (import.meta.main) {
  const root = resolve(dirname(fileURLToPath(import.meta.url)), "../../../..");
  process.exitCode = main(root);
}
