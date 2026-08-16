import { afterEach, describe, expect, test } from "bun:test";
import { mkdtemp, mkdir, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { resolve } from "node:path";
import { checkApiClientGenerated, main } from "../src/quality/check-api-client-generated.ts";

const temporaryDirectories: string[] = [];

const repository = async (): Promise<string> => {
  const root = await mkdtemp(resolve(tmpdir(), "check-api-client-"));
  temporaryDirectories.push(root);
  await Promise.all([
    mkdir(resolve(root, "openapi"), { recursive: true }),
    mkdir(resolve(root, "tools/openapi"), { recursive: true }),
    mkdir(resolve(root, "packages/api_client/lib/src"), { recursive: true }),
  ]);
  await Promise.all([
    writeFile(resolve(root, "openapi/openapi.yaml"), "openapi: 3.0.3\n"),
    writeFile(resolve(root, "tools/openapi/config.yaml"), "generatorName: dart\n"),
    writeFile(resolve(root, "tools/openapi/generate.dart"), "void main() {}\n"),
    writeFile(resolve(root, "packages/api_client/lib/api.dart"), "export 'src/model.dart';\n"),
    writeFile(resolve(root, "packages/api_client/lib/src/model.dart"), "class Model {}\n"),
  ]);
  return root;
};

afterEach(async () => {
  await Promise.all(temporaryDirectories.splice(0).map((directory) => rm(directory, { recursive: true, force: true })));
});

describe("checkApiClientGenerated", () => {
  test("writes and verifies a deterministic manifest", async () => {
    const root = await repository();
    const messages: string[] = [];

    expect(await checkApiClientGenerated(root, { write: true, writeOutput: (message) => messages.push(message) })).toBe(
      0,
    );
    expect(messages).toEqual(["Wrote generated API manifest for 5 files."]);
    const manifest = await readFile(resolve(root, "tools/openapi/api_client.generated.json"), "utf8");
    expect(manifest.endsWith("\n")).toBe(true);
    expect(Object.keys(JSON.parse(manifest))).toEqual([...Object.keys(JSON.parse(manifest))].sort());

    messages.length = 0;
    expect(await checkApiClientGenerated(root, { writeOutput: (message) => messages.push(message) })).toBe(0);
    expect(messages).toEqual(["Generated Dart API client is synchronized (5 files)."]);
  });

  test("reports every added, removed, or changed path", async () => {
    const root = await repository();
    await checkApiClientGenerated(root, { write: true, writeOutput: () => undefined });
    await writeFile(resolve(root, "packages/api_client/lib/api.dart"), "// changed\n");
    await rm(resolve(root, "packages/api_client/lib/src/model.dart"));
    await writeFile(resolve(root, "packages/api_client/lib/new.dart"), "class New {}\n");
    const errors: string[] = [];

    expect(await checkApiClientGenerated(root, { writeError: (message) => errors.push(message) })).toBe(1);
    expect(errors).toEqual([
      "Generated Dart API client is stale; regenerate these inputs/outputs:",
      "  packages/api_client/lib/api.dart",
      "  packages/api_client/lib/new.dart",
      "  packages/api_client/lib/src/model.dart",
    ]);
  });

  test("reports a missing manifest", async () => {
    const root = await repository();
    const errors: string[] = [];

    expect(await checkApiClientGenerated(root, { writeError: (message) => errors.push(message) })).toBe(1);
    expect(errors).toEqual(["Generated API manifest is missing; run mise run api:client:generate."]);
  });

  test("requires an explicit repository root", async () => {
    const errors: string[] = [];

    expect(
      await main(
        undefined,
        [],
        () => undefined,
        (message) => errors.push(message),
      ),
    ).toBe(2);
    expect(errors).toEqual(["Usage: check-api-client-generated <repository-root> [--write]"]);
  });
});
