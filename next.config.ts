import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  reactStrictMode: true,
  /* `.next/standalone` is the deployment package (scripts/assemble-standalone.mjs).
     The root is pinned so server.js always lands at the top of it. */
  output: "standalone",
  outputFileTracingRoot: process.cwd(),
  /* Public marketing content is rendered on the server, so nothing here needs
     to widen the client bundle. Any CMS/API origin belongs in a server-only
     environment variable — never in `env` or a NEXT_PUBLIC_* name, both of
     which are inlined into client JavaScript. */
};

export default nextConfig;
