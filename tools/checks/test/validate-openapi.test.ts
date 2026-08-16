import { afterEach, describe, expect, test } from "bun:test";
import { mkdtemp, mkdir, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { resolve } from "node:path";
import { main, validateOpenApi } from "../src/openapi/validate-openapi.ts";

const temporaryDirectories: string[] = [];

const repositoryWith = async (specification: string): Promise<string> => {
  const root = await mkdtemp(resolve(tmpdir(), "validate-openapi-"));
  temporaryDirectories.push(root);
  await mkdir(resolve(root, "openapi"));
  await writeFile(resolve(root, "openapi/openapi.yaml"), specification);
  return root;
};

afterEach(async () => {
  await Promise.all(temporaryDirectories.splice(0).map((directory) => rm(directory, { recursive: true, force: true })));
});

describe("validateOpenApi", () => {
  test("accepts a structurally valid OpenAPI document", async () => {
    const root = await repositoryWith("openapi: 3.0.3\ninfo:\n  title: Example\n  version: 1.0.0\npaths: {}\n");

    await expect(validateOpenApi(root)).resolves.toBeUndefined();
  });

  test("rejects an invalid OpenAPI document", async () => {
    const root = await repositoryWith("openapi: 3.0.3\ninfo:\n  title: Example\npaths: {}\n");

    await expect(validateOpenApi(root)).rejects.toThrow();
  });

  test("requires an explicit repository root", async () => {
    const errors: string[] = [];

    expect(
      await main(
        undefined,
        () => undefined,
        (message) => errors.push(message),
      ),
    ).toBe(2);
    expect(errors).toEqual(["Usage: validate-openapi <repository-root>"]);
  });
});
