import { resolve } from "node:path";
import SwaggerParser from "@apidevtools/swagger-parser";

export const validateOpenApi = async (root: string): Promise<void> => {
  await SwaggerParser.validate(resolve(root, "openapi/openapi.yaml"));
};

export const main = async (
  root: string | undefined,
  writeOutput: (message: string) => void = console.log,
  writeError: (message: string) => void = console.error,
): Promise<number> => {
  if (root === undefined) {
    writeError("Usage: validate-openapi <repository-root>");
    return 2;
  }

  try {
    await validateOpenApi(root);
    writeOutput("OpenAPI specification is valid.");
    return 0;
  } catch (error) {
    writeError(`OpenAPI specification is invalid: ${error instanceof Error ? error.message : String(error)}`);
    return 1;
  }
};

if (import.meta.main) {
  process.exitCode = await main(Bun.argv[2]);
}
