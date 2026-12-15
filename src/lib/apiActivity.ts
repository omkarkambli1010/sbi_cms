/**
 * What the API is doing right now, so the page can show a loader.
 *
 * The api client reports every request here. `reads` are fetches (screens
 * already show their own skeletons, so they only get a thin progress bar);
 * `writes` are saves, deletes and uploads, which block the page behind an
 * overlay so a second click cannot start a second save.
 */

export interface ApiActivity {
  reads: number;
  writes: number;
}

const IDLE: ApiActivity = { reads: 0, writes: 0 };
let state: ApiActivity = IDLE;
const listeners = new Set<() => void>();

function set(next: ApiActivity) {
  state = next;
  listeners.forEach((listener) => listener());
}

/** Runs `work`, counting it as in flight until it settles. */
export async function trackRequest<T>(kind: "read" | "write", work: () => Promise<T>): Promise<T> {
  const key = kind === "read" ? "reads" : "writes";
  set({ ...state, [key]: state[key] + 1 });
  try {
    return await work();
  } finally {
    set({ ...state, [key]: Math.max(0, state[key] - 1) });
  }
}

export const subscribeActivity = (listener: () => void) => {
  listeners.add(listener);
  return () => {
    listeners.delete(listener);
  };
};
export const getActivity = () => state;
export const getServerActivity = () => IDLE;
