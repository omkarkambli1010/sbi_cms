/**
 * Completes .next/standalone so that folder alone can be copied to a server
 * and run with `node server.js`.
 *
 *   node scripts/assemble-standalone.mjs <uat|production> <env file>
 *
 * Next puts server.js and a trimmed node_modules there, but not the static
 * assets or public/. It also copies .env and .env.production in whatever is
 * being built, so those are replaced with the target's own settings.
 */

import { cpSync, existsSync, readdirSync, rmSync, writeFileSync, copyFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const OUT = path.join(ROOT, ".next", "standalone");

const [environment, envFile] = process.argv.slice(2);

if (!existsSync(path.join(OUT, "server.js"))) {
  console.error('.next/standalone/server.js not found. Is output: "standalone" set in next.config.ts?');
  process.exit(1);
}

cpSync(path.join(ROOT, ".next", "static"), path.join(OUT, ".next", "static"), { recursive: true });

/* public/uploads is written by the CMS while it runs. It is data that belongs
   to the server, not to a release. */
const uploads = path.join(ROOT, "public", "uploads");
rmSync(path.join(OUT, "public"), { recursive: true, force: true });
cpSync(path.join(ROOT, "public"), path.join(OUT, "public"), {
  recursive: true,
  /* Windows hands the filter \\?\ paths, so both sides are normalised. */
  filter: (source) => path.toNamespacedPath(source) !== path.toNamespacedPath(uploads),
});

for (const name of readdirSync(OUT)) {
  if (name.startsWith(".env")) rmSync(path.join(OUT, name));
}
if (existsSync(path.join(ROOT, envFile))) {
  copyFileSync(path.join(ROOT, envFile), path.join(OUT, ".env"));
} else {
  console.warn(`${envFile} not found, so the package has no .env. Set the variables on the server.`);
}

writeFileSync(path.join(OUT, "DEPLOY_ENV"), `${environment}\n`);

console.log(`Ready for ${environment}: deploy .next/standalone and run "node server.js".`);
