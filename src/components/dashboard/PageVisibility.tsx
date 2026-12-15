"use client";

import { useEffect, useState } from "react";

import { useToast } from "@/components/ui/Toast";
import { api, ApiError } from "@/lib/apiClient";

import styles from "./section.module.css";

interface SectionRow {
  id: number;
  key: string;
  isActive: boolean;
}

/**
 * The status pill and Hide/Show button for content that several pages share,
 * where hiding the row itself would hide it on all of them. These act on one
 * page instead, writing the same flag as the page's section list.
 */
export default function PageVisibility({
  section,
  page,
  pageLabel,
  rowHidden,
  showRow,
}: {
  section: string;
  page: string;
  pageLabel: string;
  /** The shared row itself is switched off, which hides it on every page. */
  rowHidden: boolean;
  /** Switches the shared row back on. */
  showRow: () => Promise<void>;
}) {
  const toast = useToast();
  const [target, setTarget] = useState<SectionRow | null>(null);
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    let cancelled = false;

    api
      .get<SectionRow[]>(`/admin/list-sections?page=${page}`)
      .then((rows) => {
        if (!cancelled) setTarget(rows.find((candidate) => candidate.key === section) ?? null);
      })
      .catch((error) => {
        if (!cancelled) {
          toast.error(error instanceof ApiError ? error.message : "Could not load this page's setting.");
        }
      });

    return () => {
      cancelled = true;
    };
  }, [section, page, toast]);

  if (!target) return null;

  const showing = target.isActive && !rowHidden;

  async function toggle(current: SectionRow) {
    setBusy(true);

    try {
      if (current.isActive !== !showing) {
        await api.patch(`/admin/set-section-active/${current.id}`, { is_active: !showing });
        setTarget({ ...current, isActive: !showing });
      }
      if (!showing && rowHidden) await showRow();
      toast.success(showing ? `Hidden on ${pageLabel}` : `Showing on ${pageLabel}`);
    } catch (error) {
      toast.error(error instanceof ApiError ? error.message : "That change was not saved.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <>
      <span className={`${styles.pill} ${showing ? styles.pillLive : styles.pillOff}`}>
        {showing ? `Showing on ${pageLabel}` : `Hidden on ${pageLabel}`}
      </span>
      <button type="button" className={styles.rowButton} onClick={() => void toggle(target)} disabled={busy}>
        {showing ? "Hide" : "Show"}
      </button>
    </>
  );
}
