import { afterEach, beforeEach, describe, expect, test } from "bun:test";
import { mkdirSync, mkdtempSync, rmSync, unlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";

import { androidResourceLocale, placeholders, validateSources } from "../../src/quality/validate-l10n.ts";

describe("l10n validator", () => {
  const apps: string[] = [];
  const app = (): string => {
    const current = apps.at(-1);
    if (current === undefined) throw new Error("test app is not initialized");
    return current;
  };

  beforeEach(() => {
    apps.push(mkdtempSync(join(tmpdir(), "validate-l10n-")));
    mkdirSync(resolve(app(), "lib/l10n"), { recursive: true });
    writeFileSync(resolve(app(), "l10n.yaml"), "arb-dir: lib/l10n\ntemplate-arb-file: app_ja.arb\n");
    ["ja", "en"].forEach((locale) => {
      writeFileSync(
        resolve(app(), `lib/l10n/app_${locale}.arb`),
        JSON.stringify({ "@@locale": locale, title: locale }),
      );
      mkdirSync(resolve(app(), `ios/Runner/${locale}.lproj`), {
        recursive: true,
      });
      writeFileSync(
        resolve(app(), `ios/Runner/${locale}.lproj/InfoPlist.strings`),
        `"camera_usage" = "${locale} camera";\n`,
      );
    });
    mkdirSync(resolve(app(), "ios/Runner.xcodeproj"), { recursive: true });
    writeFileSync(
      resolve(app(), "ios/Runner.xcodeproj/project.pbxproj"),
      "developmentRegion = en;\nknownRegions = (\n  en,\n  ja,\n  Base,\n);\n",
    );
    ["values", "values-ja"].forEach((directory) => {
      mkdirSync(resolve(app(), `android/app/src/main/res/${directory}`), {
        recursive: true,
      });
      writeFileSync(
        resolve(app(), `android/app/src/main/res/${directory}/strings.xml`),
        '<resources><string name="camera_usage">camera</string></resources>\n',
      );
    });
  });

  afterEach(() => {
    const completedApp = apps.pop();
    if (completedApp !== undefined) rmSync(completedApp, { recursive: true, force: true });
  });

  test("uses the l10n.yaml template and accepts native locale parity", () => {
    expect(validateSources(app())).toEqual([[], 1, 2]);
  });

  test("rejects a missing native locale", () => {
    unlinkSync(resolve(app(), "android/app/src/main/res/values-ja/strings.xml"));
    expect(validateSources(app())[0]).toContainEqual(expect.stringContaining("Android strings.xml locales differ"));
  });

  test("rejects an l10n template missing from the ARB directory", () => {
    writeFileSync(resolve(app(), "l10n.yaml"), "arb-dir: lib/l10n\ntemplate-arb-file: app_fr.arb\n");
    expect(validateSources(app())[0]).toEqual(["l10n.yaml template ARB is missing: app_fr.arb"]);
  });

  test("rejects a missing iOS native string key", () => {
    writeFileSync(resolve(app(), "ios/Runner/ja.lproj/InfoPlist.strings"), '"other" = "value";\n');
    expect(validateSources(app())[0]).toContainEqual(expect.stringContaining("iOS InfoPlist.strings ja keys differ"));
  });

  test("rejects a missing Android native string key", () => {
    writeFileSync(resolve(app(), "android/app/src/main/res/values-ja/strings.xml"), "<resources />\n");
    expect(validateSources(app())[0]).toContainEqual(expect.stringContaining("Android strings.xml ja keys differ"));
  });

  test("rejects empty native string values", () => {
    writeFileSync(resolve(app(), "ios/Runner/ja.lproj/InfoPlist.strings"), '"camera_usage" = "";\n');
    expect(validateSources(app())[0]).toContainEqual(
      expect.stringContaining("iOS InfoPlist.strings ja has empty values"),
    );
  });

  test("parses ICU arguments and Android BCP 47 resource qualifiers", () => {
    expect(placeholders({ count: "{count, plural, one {One item} other {{count} items}}" }, "count")).toEqual(
      new Set(["count"]),
    );
    expect(androidResourceLocale("values-b+zh+Hant+TW")).toBe("zh-Hant-TW");
    expect(androidResourceLocale("values-ja-rJP")).toBe("ja-JP");
  });
});
