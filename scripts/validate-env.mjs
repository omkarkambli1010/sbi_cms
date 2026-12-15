/**
 * Refuses to build or start a UAT or production dashboard with settings that
 * belong somewhere else.
 *
 *   node scripts/validate-env.mjs <uat|production>
 */

const expected = process.argv[2];
const errors = [];

const value = (name) => process.env[name]?.trim() ?? "";

if (value("APP_ENV") !== expected) {
  errors.push(`APP_ENV must be "${expected}" here, not "${value("APP_ENV")}".`);
}

/** A required http(s) address, or null after recording why it is not one. */
function address(name) {
  if (!value(name)) {
    errors.push(`${name} is missing.`);
    return null;
  }
  try {
    const url = new URL(value(name));
    if (url.protocol === "http:" || url.protocol === "https:") return url;
  } catch {
    /* reported below */
  }
  errors.push(`${name} must be an http or https URL.`);
  return null;
}

/* Server to server, so it may be a private or loopback address over http. */
const backend = address("CMS_BACKEND_URL");

/* The browser calls the API at this address directly (no proxy), so it must be
   reachable from the editor's machine. */
const api = address("NEXT_PUBLIC_API_BASE_URL");
if (expected === "production" && api && ["localhost", "127.0.0.1"].includes(api.hostname)) {
  errors.push("NEXT_PUBLIC_API_BASE_URL must not point to localhost in production.");
}

/* The browser loads images from this, so it must be public. */
const media = address("NEXT_PUBLIC_MEDIA_ORIGIN");
if (media && media.protocol !== "https:") errors.push("NEXT_PUBLIC_MEDIA_ORIGIN must use HTTPS.");
if (media && ["localhost", "127.0.0.1"].includes(media.hostname)) {
  errors.push("NEXT_PUBLIC_MEDIA_ORIGIN must not point to localhost.");
}

if (expected === "production") {
  for (const [name, url] of [["CMS_BACKEND_URL", backend], ["NEXT_PUBLIC_API_BASE_URL", api], ["NEXT_PUBLIC_MEDIA_ORIGIN", media]]) {
    if (url && /uat|udn\.sbisecurities\.in/i.test(url.hostname)) errors.push(`${name} points to a UAT host.`);
  }
}

if (errors.length > 0) {
  console.error(`\nEnvironment validation failed:\n\n${errors.map((e) => `- ${e}`).join("\n")}\n`);
  process.exit(1);
}

console.log(`Environment validation passed for "${expected}".`);
