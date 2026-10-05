import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { resolve } from "node:path";
import test from "node:test";
import ts from "typescript";

type Layer = "domain" | "application" | "infrastructure";
const sourceRoot = resolve(import.meta.dirname, "../src");
const layers: Layer[] = ["domain", "application", "infrastructure"];

function importsIn(path: string): Array<{ specifier: string; typeOnly: boolean }> {
  const source = ts.createSourceFile(path, readFileSync(path, "utf8"), ts.ScriptTarget.Latest, true);
  return source.statements.flatMap((statement) => {
    if (ts.isImportDeclaration(statement) && ts.isStringLiteral(statement.moduleSpecifier)) {
      const clause = statement.importClause;
      const typeOnly = !!clause && (clause.isTypeOnly ||
        (!!clause.namedBindings && ts.isNamedImports(clause.namedBindings) &&
          clause.namedBindings.elements.every((element) => element.isTypeOnly)));
      return [{ specifier: statement.moduleSpecifier.text, typeOnly }];
    }
    if (ts.isExportDeclaration(statement) && statement.moduleSpecifier && ts.isStringLiteral(statement.moduleSpecifier)) {
      return [{ specifier: statement.moduleSpecifier.text, typeOnly: statement.isTypeOnly }];
    }
    return [];
  });
}

test("Worker domain, application, and infrastructure imports follow their boundaries", () => {
  const violations: string[] = [];
  for (const layer of layers) {
    for (const entry of readdirSync(resolve(sourceRoot, layer))) {
      if (!entry.endsWith(".ts")) continue;
      const path = resolve(sourceRoot, layer, entry);
      for (const imported of importsIn(path)) {
        if (!imported.specifier.startsWith(".")) {
          if (layer !== "infrastructure" && /^(?:hono|kysely|drizzle-orm|@notsplol\/kysely-d1)(?:\/|$)/.test(imported.specifier)) {
            violations.push(`${layer}/${entry} -> ${imported.specifier}`);
          }
          continue;
        }
        const target = resolve(sourceRoot, layer, imported.specifier);
        const targetLayer = layers.find((name) => target.startsWith(resolve(sourceRoot, name) + "/"));
        const isDatabase = target.startsWith(resolve(sourceRoot, "db") + "/");
        const allowed = layer === "domain"
          ? targetLayer === "domain"
          : layer === "application"
            ? targetLayer === "application" || targetLayer === "domain"
            : targetLayer === "infrastructure" || targetLayer === "domain" || isDatabase ||
              (targetLayer === "application" && imported.typeOnly);
        if (!allowed) violations.push(`${layer}/${entry} -> ${imported.specifier}`);
      }
    }
  }
  assert.deepEqual(violations, []);
});
