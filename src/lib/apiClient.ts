/**
 * The browser's side of the API contract in `src/server/api/respond.ts`.
 *
 * Every route answers `{ ok: true, data }` or `{ ok: false, error }`, so this
 * unwraps the envelope once and throws a typed error the forms can read. A
 * screen therefore never inspects `response.status` or reaches into an error
 * body: it catches `ApiError` and asks it for `fields`.
 */

export interface ApiErrorBody {
  message: string;
  code: string;
  fields?: Record<string, string>;
}

export class ApiError extends Error {
  readonly code: string;
  readonly status: number;
  readonly fields: Record<string, string>;

  constructor(body: ApiErrorBody, status: number) {
    super(body.message);
    this.name = "ApiError";
    this.code = body.code;
    this.status = status;
    this.fields = body.fields ?? {};
  }
}

async function unwrap<T>(response: Response): Promise<T> {
  let payload: unknown;

  try {
    payload = await response.json();
  } catch {
    throw new ApiError(
      { message: "The server sent a response this page could not read.", code: "unreadable" },
      response.status,
    );
  }

  const body = payload as { ok?: boolean; data?: T; error?: ApiErrorBody };

  if (!body.ok) {
    throw new ApiError(
      body.error ?? { message: "Something went wrong.", code: "unknown" },
      response.status,
    );
  }

  return body.data as T;
}

/**
 * Where the Go API lives, as the browser reaches it: straight at the service,
 * with no Next.js proxy in between. Calls look like
 * `http://localhost:8080/api/v1/admin/...`, so the network tab shows the real
 * endpoint. Set NEXT_PUBLIC_API_BASE_URL per environment (it is inlined at
 * build time); the service must list this app's origin in CMS_CORS_ORIGINS.
 */
export const API_BASE = (process.env.NEXT_PUBLIC_API_BASE_URL?.trim() || "http://localhost:8080/api/v1").replace(/\/+$/, "");

import { trackRequest } from "./apiActivity";

async function send<T>(method: string, path: string, body?: unknown): Promise<T> {
  return trackRequest(method === "GET" ? "read" : "write", () => sendNow<T>(method, path, body));
}

async function sendNow<T>(method: string, path: string, body?: unknown): Promise<T> {
  const response = await fetch(`${API_BASE}${path}`, {
    method,
    headers: body === undefined ? undefined : { "content-type": "application/json" },
    body: body === undefined ? undefined : JSON.stringify(body),
    /* The session cookie belongs to the API's host, so it is sent explicitly
       on these cross-origin calls. Never cache an admin read, or two editors
       see different truths. */
    credentials: "include",
    cache: "no-store",
  });

  return unwrap<T>(response);
}

export const api = {
  get: <T>(path: string) => send<T>("GET", path),
  post: <T>(path: string, body?: unknown) => send<T>("POST", path, body),
  put: <T>(path: string, body?: unknown) => send<T>("PUT", path, body),
  patch: <T>(path: string, body?: unknown) => send<T>("PATCH", path, body),
  del: <T>(path: string) => send<T>("DELETE", path),

  /** Uploads go as multipart, so they bypass the JSON body helper. */
  upload: <T>(path: string, form: FormData): Promise<T> =>
    trackRequest("write", async () => {
      const response = await fetch(`${API_BASE}${path}`, {
        method: "POST",
        body: form,
        credentials: "include",
        cache: "no-store",
      });
      return unwrap<T>(response);
    }),
};
