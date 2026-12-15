"use client";

import { useSyncExternalStore } from "react";

import { getActivity, getServerActivity, subscribeActivity } from "@/lib/apiActivity";

import styles from "./loader.module.css";

/**
 * Mounted once in the root layout. While a save, delete or upload is in flight
 * it puts an invisible layer over the page, so a second click cannot start a
 * second write. It draws nothing: what the editor sees while waiting is the
 * skeleton on the screen or drawer that asked (reads show skeletons themselves).
 */
export default function WriteGuard() {
  const { writes } = useSyncExternalStore(subscribeActivity, getActivity, getServerActivity);
  return writes > 0 ? <div className={styles.guard} aria-hidden="true" /> : null;
}
