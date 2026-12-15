import type { NextConfig } from "next";

const dev = process.env.NODE_ENV !== "production";

/* Origins the dashboard is allowed to talk to or load images from. The API is
   called straight from the browser (no proxy), so it has to be in connect-src. */
const origin = (value: string | undefined) => {
  try {
    return value ? new URL(value).origin : "";
  } catch {
    return "";
  }
};
const apiOrigin = origin(process.env.NEXT_PUBLIC_API_BASE_URL) || "http://localhost:8080";
const mediaOrigin = origin(process.env.NEXT_PUBLIC_MEDIA_ORIGIN);

/* The dashboard renders no third-party content. Scripts keep 'unsafe-inline'
   because Next.js emits inline bootstrap scripts; 'unsafe-eval' and websockets
   are for the development server only. Everything else is closed. */
const csp = [
  "default-src 'self'",
  `script-src 'self' 'unsafe-inline'${dev ? " 'unsafe-eval'" : ""}`,
  "style-src 'self' 'unsafe-inline'",
  `img-src 'self' data: blob: ${apiOrigin} ${mediaOrigin}`.trim(),
  "font-src 'self' data:",
  `connect-src 'self' ${apiOrigin}${dev ? " ws: wss:" : ""}`,
  "object-src 'none'",
  "base-uri 'self'",
  "form-action 'self'",
  "frame-ancestors 'none'",
].join("; ");

const securityHeaders = [
  { key: "Content-Security-Policy", value: csp },
  { key: "X-Content-Type-Options", value: "nosniff" },
  { key: "X-Frame-Options", value: "DENY" },
  { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
  { key: "Permissions-Policy", value: "camera=(), microphone=(), geolocation=(), usb=(), payment=()" },
  { key: "Cross-Origin-Opener-Policy", value: "same-origin" },
  ...(dev ? [] : [{ key: "Strict-Transport-Security", value: "max-age=31536000; includeSubDomains" }]),
];

const nextConfig: NextConfig = {
  reactStrictMode: true,
  /* No "X-Powered-By: Next.js": it only tells an attacker what to look up. */
  poweredByHeader: false,
  /* `.next/standalone` is the deployment package (scripts/assemble-standalone.mjs).
     The root is pinned so server.js always lands at the top of it. */
  output: "standalone",
  outputFileTracingRoot: process.cwd(),
  async headers() {
    return [
      { source: "/:path*", headers: securityHeaders },
      {
        /* An uploaded file opened directly is a document on this origin. An SVG
           could carry script, so it is sandboxed: it renders, it cannot run. */
        source: "/uploads/:path*",
        headers: [
          { key: "Content-Security-Policy", value: "default-src 'none'; img-src 'self' data:; style-src 'unsafe-inline'; sandbox" },
          { key: "X-Content-Type-Options", value: "nosniff" },
        ],
      },
    ];
  },
};

export default nextConfig;
