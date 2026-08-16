import { createHash } from "node:crypto";
import { mkdir, readFile, readdir, writeFile } from "node:fs/promises";
import { dirname, relative, resolve, sep } from "node:path";

const inputPaths = ["openapi/openapi.yaml", "tools/openapi/config.yaml", "tools/openapi/generate.dart"] as const;
const packagePath = "packages/api_client/lib";
const manifestPath = "tools/openapi/api_client.generated.json";

type Manifest = Record<string, string>;

const findDartFiles = async (directory: string): Promise<string[]> => {
  const entries = await readdir(directory, { withFileTypes: true });
  const paths = await Promise.all(
    entries.map(async (entry) => {
      const path = resolve(directory, entry.name);
      if (entry.isDirectory()) {
        return findDartFiles(path);
      }
      return entry.isFile() && entry.name.endsWith(".dart") ? [path] : [];
    }),
  );
  return paths.flat().sort();
};

const digest = async (path: string): Promise<string> => {
  return createHash("sha256")
    .update(await readFile(path))
    .digest("hex");
};

const repositoryPath = (root: string, path: string): string => {
  return relative(root, path).split(sep).join("/");
};

export const snapshot = async (root: string): Promise<Manifest> => {
  const absoluteRoot = resolve(root);
  const paths = [
    ...inputPaths.map((path) => resolve(absoluteRoot, path)),
    ...(await findDartFiles(resolve(absoluteRoot, packagePath))),
  ];
  const entries = await Promise.all(
    paths.map(async (path) => [repositoryPath(absoluteRoot, path), await digest(path)] as const),
  );
  return Object.fromEntries(entries);
};

const readManifest = async (manifest: string): Promise<Manifest | undefined> => {
  try {
    return JSON.parse(await readFile(manifest, "utf8")) as Manifest;
  } catch (error) {
    if (error instanceof Error && "code" in error && error.code === "ENOENT") {
      return undefined;
    }
    throw error;
  }
};

export const checkApiClientGenerated = async (
  root: string,
  options: {
    write?: boolean;
    writeOutput?: (message: string) => void;
    writeError?: (message: string) => void;
  } = {},
): Promise<number> => {
  const writeOutput = options.writeOutput ?? console.log;
  const writeError = options.writeError ?? console.error;
  const absoluteRoot = resolve(root);
  const manifest = resolve(absoluteRoot, manifestPath);
  const current = await snapshot(absoluteRoot);

  if (options.write === true) {
    await mkdir(dirname(manifest), { recursive: true });
    const sorted = Object.fromEntries(
      Object.entries(current).sort(([left], [right]) => {
        if (left === right) {
          return 0;
        }
        return left > right ? 1 : -1;
      }),
    );
    await writeFile(manifest, `${JSON.stringify(sorted, null, 2)}\n`, "utf8");
    writeOutput(`Wrote generated API manifest for ${Object.keys(current).length} files.`);
    return 0;
  }

  const expected = await readManifest(manifest);
  if (expected === undefined) {
    writeError("Generated API manifest is missing; run mise run api:client:generate.");
    return 1;
  }

  const changed = [...new Set([...Object.keys(expected), ...Object.keys(current)])]
    .filter((path) => expected[path] !== current[path])
    .sort();
  if (changed.length === 0) {
    writeOutput(`Generated Dart API client is synchronized (${Object.keys(current).length} files).`);
    return 0;
  }

  writeError("Generated Dart API client is stale; regenerate these inputs/outputs:");
  changed.forEach((path) => {
    writeError(`  ${path}`);
  });
  return 1;
};

export const main = async (
  root: string | undefined,
  args: readonly string[],
  writeOutput: (message: string) => void = console.log,
  writeError: (message: string) => void = console.error,
): Promise<number> => {
  if (root === undefined || args.some((argument) => argument !== "--write")) {
    writeError("Usage: check-api-client-generated <repository-root> [--write]");
    return 2;
  }
  return checkApiClientGenerated(root, {
    write: args.includes("--write"),
    writeOutput,
    writeError,
  });
};

if (import.meta.main) {
  process.exitCode = await main(Bun.argv[2], Bun.argv.slice(3));
}
