import { createHash } from "node:crypto";
import { existsSync, readFileSync } from "node:fs";
import { basename, dirname, resolve } from "node:path";

import { parse as parseMessage, type Token } from "@messageformat/parser";
import { execa } from "execa";
import { globSync } from "fast-glob";
import { XMLParser } from "fast-xml-parser";
import { parse as parseYaml } from "yaml";

export type ValidationResult = readonly [errors: string[], messageCount: number, localeCount: number];

type JsonObject = Record<string, unknown>;

const isObject = (value: unknown): value is JsonObject => {
  return typeof value === "object" && value !== null && !Array.isArray(value);
};

const sorted = (values: Iterable<string>): string[] => {
  return [...values].sort((left, right) => left.localeCompare(right));
};

const difference = (left: Set<string>, right: Set<string>): string[] => {
  return sorted([...left].filter((value) => !right.has(value)));
};

const formatList = (values: Iterable<string>): string => {
  return `[${sorted(values)
    .map((value) => `'${value.replaceAll("'", "\\'")}'`)
    .join(", ")}]`;
};

const formatValue = (value: unknown): string => {
  if (typeof value === "string") return `'${value.replaceAll("'", "\\'")}'`;
  if (value === undefined || value === null) return "None";
  return String(value);
};

export const messages = (document: JsonObject): Set<string> => {
  return new Set(Object.keys(document).filter((key) => !key.startsWith("@")));
};

const collectMessageArguments = (tokens: readonly Token[], result: Set<string>): void => {
  tokens.forEach((token) => {
    if ("arg" in token && typeof token.arg === "string") result.add(token.arg);
    if ("param" in token && Array.isArray(token.param)) collectMessageArguments(token.param, result);
    if ("cases" in token && Array.isArray(token.cases)) {
      token.cases.forEach((messageCase) => {
        collectMessageArguments(messageCase.tokens, result);
      });
    }
  });
};

export const placeholders = (document: JsonObject, key: string): Set<string> => {
  const value = document[key];
  if (typeof value !== "string") return new Set();
  const result = new Set<string>();
  collectMessageArguments(parseMessage(value), result);
  return result;
};

export const metadataPlaceholders = (document: JsonObject, key: string): Set<string> => {
  const metadata = document[`@${key}`];
  if (!isObject(metadata) || !isObject(metadata.placeholders)) return new Set();
  return new Set(Object.keys(metadata.placeholders));
};

export const digest = (path: string): string => {
  return createHash("sha256").update(readFileSync(path)).digest("hex");
};

export const normalizeLocale = (value: string): string => {
  return value.replaceAll("_", "-");
};

export const androidResourceLocale = (directoryName: string): string | undefined => {
  if (directoryName.startsWith("values-b+")) return directoryName.slice("values-b+".length).split("+").join("-");
  const match = /^values-([a-z]{2,3})(?:-r([A-Z]{2}))?$/.exec(directoryName);
  if (match === null) return undefined;
  const language = match[1];
  const region = match[2];
  return region === undefined ? language : `${language}-${region}`;
};

export const iosStringValues = (path: string): Record<string, string> => {
  const source = readFileSync(path, "utf8");
  return Object.fromEntries(
    [...source.matchAll(/^\s*"([^"]+)"\s*=\s*"([^"]*)"\s*;/gm)].map((match) => [match[1] ?? "", match[2] ?? ""]),
  );
};

const xmlText = (value: unknown): string => {
  if (typeof value === "string" || typeof value === "number" || typeof value === "boolean") return String(value);
  if (Array.isArray(value)) return value.map(xmlText).join("");
  if (!isObject(value)) return "";
  return Object.entries(value)
    .filter(([key]) => !key.startsWith("@_"))
    .map(([, child]) => xmlText(child))
    .join("");
};

export const androidStringValues = (path: string): Record<string, string> => {
  const parser = new XMLParser({ ignoreAttributes: false, trimValues: false });
  const parsed: unknown = parser.parse(readFileSync(path, "utf8"));
  if (!isObject(parsed) || !isObject(parsed.resources)) return {};
  const strings = parsed.resources.string;
  const elements = Array.isArray(strings) ? strings : strings === undefined ? [] : [strings];
  const entries: [string, string][] = elements.flatMap((element) =>
    isObject(element) && typeof element["@_name"] === "string" ? [[element["@_name"], xmlText(element).trim()]] : [],
  );
  return Object.fromEntries(entries);
};

export const validateNativeValues = (
  documents: Record<string, Record<string, string>>,
  options: { label: string; reference: string },
): string[] => {
  const expected = new Set(Object.keys(documents[options.reference] ?? {}));
  return sorted(Object.keys(documents)).flatMap((locale) => {
    const values = documents[locale] ?? {};
    const keys = new Set(Object.keys(values));
    const keyErrors =
      difference(expected, keys).length > 0 || difference(keys, expected).length > 0
        ? [
            `${options.label} ${locale} keys differ from ${options.reference}: ` +
              `missing ${formatList(difference(expected, keys))}, unexpected ${formatList(difference(keys, expected))}`,
          ]
        : [];
    const empty = sorted(
      Object.entries(values)
        .filter(([, value]) => value.trim().length === 0)
        .map(([key]) => key),
    );
    const emptyErrors = empty.length > 0 ? [`${options.label} ${locale} has empty values: ${empty.join(", ")}`] : [];
    return [...keyErrors, ...emptyErrors];
  });
};

const configValue = (config: unknown, key: string): string | undefined => {
  return isObject(config) && typeof config[key] === "string" ? config[key] : undefined;
};

const parseJsonObject = (path: string): JsonObject => {
  const value: unknown = JSON.parse(readFileSync(path, "utf8"));
  if (!isObject(value)) throw new TypeError(`${path} must contain a JSON object`);
  return value;
};

export const validateSources = (appRoot: string): ValidationResult => {
  const app = resolve(appRoot);
  const errors: string[] = [];
  const l10nConfig = resolve(app, "l10n.yaml");
  if (!existsSync(l10nConfig)) return [["l10n.yaml is missing"], 0, 0];
  const config: unknown = parseYaml(readFileSync(l10nConfig, "utf8"));
  const arbDirectory = resolve(app, configValue(config, "arb-dir") ?? "lib/l10n");
  const templateName = configValue(config, "template-arb-file");
  if (templateName === undefined) return [["l10n.yaml: template-arb-file is required"], 0, 0];

  const arbPaths = globSync("app_*.arb", {
    absolute: true,
    cwd: arbDirectory,
  }).sort();
  const documents = Object.fromEntries(arbPaths.map((path) => [basename(path), parseJsonObject(path)]));
  const template = documents[templateName];
  if (template === undefined)
    return [[`l10n.yaml template ARB is missing: ${templateName}`], 0, Object.keys(documents).length];

  const templateKeys = messages(template);
  const locales = new Set<string>();
  sorted(Object.keys(documents)).forEach((name) => {
    const document = documents[name];
    if (document === undefined) return;
    const filenameLocale = normalizeLocale(name.replace(/^app_/, "").replace(/\.arb$/, ""));
    const declaredLocale = document["@@locale"];
    const normalizedDeclared = typeof declaredLocale === "string" ? normalizeLocale(declaredLocale) : declaredLocale;
    if (normalizedDeclared !== filenameLocale) {
      errors.push(`${name}: @@locale must be ${formatValue(filenameLocale)}, got ${formatValue(declaredLocale)}`);
    }
    locales.add(filenameLocale);

    const currentKeys = messages(document);
    const missing = difference(templateKeys, currentKeys);
    const extra = difference(currentKeys, templateKeys);
    if (missing.length > 0) errors.push(`${name}: missing messages: ${missing.join(", ")}`);
    if (extra.length > 0) errors.push(`${name}: unexpected messages: ${extra.join(", ")}`);
    sorted([...templateKeys].filter((candidate) => currentKeys.has(candidate))).forEach((key) => {
      const value = document[key];
      if (typeof value !== "string" || value.trim().length === 0) {
        errors.push(`${name}: ${key} must be a non-empty string`);
        return;
      }
      const actual = placeholders(document, key);
      const expected = placeholders(template, key);
      const declared = metadataPlaceholders(document, key);
      if (difference(actual, expected).length > 0 || difference(expected, actual).length > 0) {
        errors.push(`${name}: ${key} placeholders differ: expected ${formatList(expected)}, got ${formatList(actual)}`);
      }
      if (difference(declared, actual).length > 0 || difference(actual, declared).length > 0) {
        errors.push(
          `${name}: @${key}.placeholders differs from the message: declared ${formatList(declared)}, used ${formatList(actual)}`,
        );
      }
    });
  });

  const projectPath = resolve(app, "ios/Runner.xcodeproj/project.pbxproj");
  const developmentRegion: string | undefined = existsSync(projectPath)
    ? (() => {
        const project = readFileSync(projectPath, "utf8");
        const developmentMatch = /\bdevelopmentRegion\s*=\s*([^;]+);/.exec(project);
        const developmentRegion =
          developmentMatch?.[1] === undefined ? undefined : normalizeLocale(developmentMatch[1].trim());
        const regionsMatch = /\bknownRegions\s*=\s*\((?<body>.*?)\);/s.exec(project);
        const knownRegions = new Set(
          (regionsMatch?.groups?.body ?? "")
            .split(",")
            .map((value) => value.trim().replace(/^"|"$/g, ""))
            .filter((value) => value.length > 0 && value !== "Base")
            .map(normalizeLocale),
        );
        if (difference(knownRegions, locales).length > 0 || difference(locales, knownRegions).length > 0) {
          errors.push(`iOS knownRegions differ: expected ${formatList(locales)}, got ${formatList(knownRegions)}`);
        }
        return developmentRegion;
      })()
    : (() => {
        errors.push("ios/Runner.xcodeproj/project.pbxproj is missing");
        return undefined;
      })();

  const iosDocuments: Record<string, Record<string, string>> = {};
  globSync("*.lproj/InfoPlist.strings", {
    absolute: true,
    cwd: resolve(app, "ios/Runner"),
  })
    .sort()
    .forEach((path) => {
      iosDocuments[normalizeLocale(basename(dirname(path)).replace(/\.lproj$/, ""))] = iosStringValues(path);
    });
  const iosLocales = new Set(Object.keys(iosDocuments));
  const iosNeedsPermissionText =
    existsSync(resolve(app, "ios/Runner/Info.plist")) &&
    /<key>NS[A-Za-z]+UsageDescription<\/key>/.test(readFileSync(resolve(app, "ios/Runner/Info.plist"), "utf8"));
  if (
    (iosLocales.size > 0 || iosNeedsPermissionText) &&
    (difference(iosLocales, locales).length > 0 || difference(locales, iosLocales).length > 0)
  ) {
    errors.push(`iOS InfoPlist.strings locales differ: expected ${formatList(locales)}, got ${formatList(iosLocales)}`);
  }
  if (developmentRegion !== undefined) {
    errors.push(
      ...validateNativeValues(iosDocuments, {
        label: "iOS InfoPlist.strings",
        reference: developmentRegion,
      }),
    );
  }

  const androidRes = resolve(app, "android/app/src/main/res");
  const defaultStrings = resolve(androidRes, "values/strings.xml");
  const localizedAndroid: Record<string, Record<string, string>> = {};
  globSync("values-*/strings.xml", { absolute: true, cwd: androidRes })
    .sort()
    .forEach((path) => {
      const locale = androidResourceLocale(basename(dirname(path)));
      if (locale !== undefined) localizedAndroid[locale] = androidStringValues(path);
    });
  const androidLocales = new Set(Object.keys(localizedAndroid));
  const androidManifest = resolve(app, "android/app/src/main/AndroidManifest.xml");
  const androidNeedsStrings =
    existsSync(androidManifest) && /@string\/[A-Za-z0-9_]+/.test(readFileSync(androidManifest, "utf8"));
  const hasAndroidStrings = existsSync(defaultStrings) || androidLocales.size > 0 || androidNeedsStrings;
  if (hasAndroidStrings && !existsSync(defaultStrings)) errors.push("Android default values/strings.xml is missing");
  if (hasAndroidStrings && developmentRegion !== undefined) androidLocales.add(developmentRegion);
  if (
    hasAndroidStrings &&
    (difference(androidLocales, locales).length > 0 || difference(locales, androidLocales).length > 0)
  ) {
    errors.push(
      `Android strings.xml locales differ: expected ${formatList(locales)}, got ${formatList(androidLocales)}`,
    );
  }
  if (existsSync(defaultStrings) && developmentRegion !== undefined) {
    errors.push(
      ...validateNativeValues(
        {
          [developmentRegion]: androidStringValues(defaultStrings),
          ...localizedAndroid,
        },
        { label: "Android strings.xml", reference: developmentRegion },
      ),
    );
  }

  return [errors, templateKeys.size, Object.keys(documents).length];
};

const generatedDigests = (arbDirectory: string): Record<string, string> => {
  return Object.fromEntries(
    globSync("app_localizations*.dart", { absolute: true, cwd: arbDirectory })
      .sort()
      .map((path) => [path, digest(path)]),
  );
};

export const main = async (appRoot = resolve(import.meta.dir, "../../../..")): Promise<number> => {
  const app = resolve(appRoot);
  const [sourceErrors, messageCount, localeCount] = validateSources(app);
  const errors = [...sourceErrors];
  const configPath = resolve(app, "l10n.yaml");
  const config: unknown = existsSync(configPath) ? parseYaml(readFileSync(configPath, "utf8")) : {};
  const arbDirectory = resolve(app, configValue(config, "arb-dir") ?? "lib/l10n");
  const before = generatedDigests(arbDirectory);
  const result = await execa("flutter", ["gen-l10n"], {
    cwd: app,
    reject: false,
    stdio: "inherit",
  });
  if (result.exitCode !== 0) errors.push("flutter gen-l10n failed");
  const after = generatedDigests(arbDirectory);
  if (JSON.stringify(before) !== JSON.stringify(after)) {
    errors.push("generated localization Dart was stale; review and keep the regenerated files");
  }

  if (errors.length > 0) {
    errors.forEach((error) => {
      console.error(`l10n validation: ${error}`);
    });
    return 1;
  }
  console.log(`Localization validation passed: ${messageCount} messages across ${localeCount} locales.`);
  return 0;
};

if (import.meta.main) process.exitCode = await main(process.argv[2]);
