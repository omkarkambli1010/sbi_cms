/**
 * Builds or starts the app for one deployment environment.
 *
 *   node scripts/run-env.mjs uat  build        (npm run build:uat)
 *   node scripts/run-env.mjs prod start 3000   (npm run start:prod)
 *
 * UAT and production stay apart in three ways:
 *
 *   1. Values come from .env.uat or .env.production (or the shell, for a
 *      pipeline that has no file).
 *   2. Next also loads .env.local, .env and, for ANY production build,
 *      .env.production. Every name those files define and the target does not
 *      is set to empty here, so nothing leaks from one environment into another.
 *   3. The package in .next/standalone records which environment it was built
 *      for, and only the matching start command will run it.
 */

import { spawnSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

const TARGETS = {
  uat: { file: ".env.uat", environment: "uat" },
  prod: { file: ".env.production", environment: "production" },
};

/* The files Next reads on its own during `next build`. */
const NEXT_LOADS = [".env.production.local", ".env.local", ".env.production", ".env"];

const [name, command, defaultPort = "3000"] = process.argv.slice(2);
const target = TARGETS[name];

if (!target || !["build", "start"].includes(command)) {
  console.error("Usage: node scripts/run-env.mjs <uat|prod> <build|start> [port]");
  process.exit(1);
}

/** KEY=VALUE lines; surrounding quotes and trailing comments are dropped. */
function readEnvFile(file) {
  const full = path.join(ROOT, file);
  if (!existsSync(full)) return {};

  const values = {};
  for (const line of readFileSync(full, "utf8").split(/\r?\n/)) {
    const match = line.match(/^\s*(?:export\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)$/);
    if (!match) continue;
    const [, key, raw] = match;
    const quoted = raw.match(/^(["'])(.*)\1\s*(?:#.*)?$/);
    values[key] = quoted ? quoted[2] : raw.replace(/(^|\s+)#.*$/, "").trim();
  }
  return values;
}

if (!existsSync(path.join(ROOT, target.file))) {
  console.warn(`${target.file} not found; using variables from the shell. See ${target.file}.example.`);
}

const env = { ...process.env, ...readEnvFile(target.file) };

for (const file of NEXT_LOADS) {
  if (file === target.file) continue;
  for (const key of Object.keys(readEnvFile(file))) env[key] ??= "";
}

/** Runs a Node script and ends this process if it fails. */
function run(args) {
  const result = spawnSync(process.execPath, args, { cwd: ROOT, env, stdio: "inherit" });
  if (result.status !== 0) process.exit(result.status ?? 1);
}

run([path.join("scripts", "validate-env.mjs"), target.environment]);

if (command === "build") {
  run([path.join("node_modules", "next", "dist", "bin", "next"), "build"]);
  run([path.join("scripts", "assemble-standalone.mjs"), target.environment, target.file]);
} else {
  const marker = path.join(ROOT, ".next", "standalone", "DEPLOY_ENV");
  const built = existsSync(marker) ? readFileSync(marker, "utf8").trim() : "";

  if (built !== target.environment) {
    console.error(`.next/standalone is ${built ? `a ${built} build` : "missing"}. Run npm run build:${name} first.`);
    process.exit(1);
  }

  /* HOSTNAME is often already set to the machine's name, so it is overridden. */
  Object.assign(env, { NODE_ENV: "production", HOSTNAME: "0.0.0.0", PORT: process.env.PORT || defaultPort });
  run([path.join(".next", "standalone", "server.js")]);
}
