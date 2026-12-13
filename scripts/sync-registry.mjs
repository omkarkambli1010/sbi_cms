#!/usr/bin/env node
/**
 * Writes the dashboard's field registries into cms-backend.
 *
 *   node scripts/sync-registry.mjs
 *
 * The Go API validates against registry.json, so the file is generated rather
 * than kept by hand: `pages` from src/server/cms/pages.ts (About, Leadership,
 * Sector) and the rest from src/server/cms/registry.ts (the home folds and the
 * footer).
 *
 *   CMS_BACKEND_DIR   path to cms-backend (default D:\tmp\cms-backend)
 *   --check           fail instead of writing when registry.json is out of date
 */

import { mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

import ts from "typescript";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const BACKEND = process.env.CMS_BACKEND_DIR ?? "D:/tmp/cms-backend";
const TARGET = path.join(BACKEND, "internal", "cms", "registry.json");
const check = process.argv.includes("--check");

const dir = mkdtempSync(path.join(tmpdir(), "sbi-registry-"));

/* Neither file imports anything at runtime, so each transpiles to a module
   that loads on its own. */
async function load(name) {
  const source = readFileSync(path.join(ROOT, "src", "server", "cms", `${name}.ts`), "utf8");
  const js = ts
    .transpileModule(source, {
      compilerOptions: { module: ts.ModuleKind.ESNext, target: ts.ScriptTarget.ES2022 },
    })
    .outputText.replace(/^import .*$/gm, ""); // pages.ts: type-only import of ./registry
  const file = path.join(dir, `${name}.mjs`);
  writeFileSync(file, js, "utf8");
  return import(pathToFileURL(file).href);
}

const home = await load("registry");
const { CONTENT_PAGES } = await load("pages");

/* The Go side's field struct has no zero-value surprises: undefined keys are
   dropped by JSON.stringify, which is what `omitempty` wants. */
const generated = JSON.parse(
  JSON.stringify({
    sectionOrder: home.SECTION_ORDER,
    sections: home.SECTIONS,
    footer: home.FOOTER_COLLECTIONS,
    blockFields: home.BLOCK_FIELDS,
    pages: CONTENT_PAGES,
  }, (key, value) => (key === "image" ? undefined : value)),
);

const raw = readFileSync(TARGET, "utf8");
const eol = raw.includes("\r\n") ? "\r\n" : "\n";
const registry = JSON.parse(raw);

const same = Object.entries(generated).every(
  ([key, value]) => JSON.stringify(registry[key]) === JSON.stringify(value),
);
if (same) {
  console.log("registry.json is up to date.");
  process.exit(0);
}
if (check) {
  console.error("registry.json is out of date. Run: node scripts/sync-registry.mjs");
  process.exit(1);
}

Object.assign(registry, generated);
writeFileSync(TARGET, JSON.stringify(registry, null, 2).replace(/\n/g, eol) + eol, "utf8");
console.log(`Wrote ${TARGET}`);
