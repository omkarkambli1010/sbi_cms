"use client";

import { useCallback, useEffect, useRef, useState } from "react";

import ConfirmDialog from "@/components/ui/ConfirmDialog";
import { EmptyState, ErrorState, Skeleton } from "@/components/ui/States";
import { useToast } from "@/components/ui/Toast";
import { api, ApiError } from "@/lib/apiClient";

import section from "./section.module.css";
import styles from "./SeoFilesScreen.module.css";

/**
 * XML files for search engines: sitemap.xml and any other .xml (a sitemap
 * index, image or news sitemap, a feed). Uploading a name that already exists
 * replaces it. The file is read in the browser and sent as text; the backend
 * checks it is well-formed XML before it is stored.
 */

interface SeoFile {
  id: string;
  file_name: string;
  size_bytes: number;
  updated_at: string;
}

const MAX_BYTES = 10 * 1024 * 1024;
/* Mirrors cms.seo_file_upsert (migration 022), which is what enforces it. */
const MAX_FILES = 3;
const NAME_RE = /^[a-z0-9][a-z0-9._-]{0,98}\.xml$/;

function sizeLabel(bytes: number) {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1048576) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / 1048576).toFixed(1)} MB`;
}

export default function SeoFilesScreen() {
  const toast = useToast();
  const picker = useRef<HTMLInputElement>(null);

  const [files, setFiles] = useState<SeoFile[] | null>(null);
  const [failure, setFailure] = useState<string | null>(null);
  const [name, setName] = useState("");
  const [content, setContent] = useState<string | null>(null);
  const [problem, setProblem] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [preview, setPreview] = useState<{ name: string; content: string } | null>(null);
  const [removing, setRemoving] = useState<SeoFile | null>(null);

  const [reload, setReload] = useState(0);
  const load = useCallback(async () => setReload((n) => n + 1), []);

  useEffect(() => {
    let cancelled = false;
    api
      .get<{ items: SeoFile[] }>("/admin/list-seo-files")
      .then((data) => {
        if (cancelled) return;
        setFiles(data.items);
        setFailure(null);
      })
      .catch((error) => {
        if (!cancelled) setFailure(error instanceof ApiError ? error.message : "Could not load the files.");
      });
    return () => {
      cancelled = true;
    };
  }, [reload]);

  async function choose(event: React.ChangeEvent<HTMLInputElement>) {
    const file = event.target.files?.[0];
    event.target.value = "";
    setProblem(null);
    if (!file) return;
    if (file.size > MAX_BYTES) {
      setProblem("The file is larger than 10 MB.");
      return;
    }
    setContent(await file.text());
    setName(file.name.toLowerCase());
  }

  async function upload() {
    if (content === null) return;
    const clean = name.trim().toLowerCase();
    if (!NAME_RE.test(clean)) {
      setProblem("Use a lowercase file name ending in .xml, e.g. sitemap.xml.");
      return;
    }
    setBusy(true);
    setProblem(null);
    try {
      await api.put(`/admin/upload-seo-file/${encodeURIComponent(clean)}`, { content });
      toast.success(`${clean} saved.`);
      setContent(null);
      setName("");
      await load();
    } catch (error) {
      setProblem(
        error instanceof ApiError ? (error.fields.content ?? error.fields.name ?? error.message) : "Upload failed.",
      );
    } finally {
      setBusy(false);
    }
  }

  async function show(file: SeoFile) {
    try {
      const row = await api.get<{ content: string }>(`/admin/get-seo-file/${encodeURIComponent(file.file_name)}`);
      setPreview({ name: file.file_name, content: row.content });
    } catch (error) {
      toast.error(error instanceof ApiError ? error.message : "Could not open the file.");
    }
  }

  async function remove() {
    if (!removing) return;
    setBusy(true);
    try {
      await api.del(`/admin/delete-seo-file/${encodeURIComponent(removing.file_name)}`);
      toast.success(`${removing.file_name} deleted.`);
      if (preview?.name === removing.file_name) setPreview(null);
      setRemoving(null);
      await load();
    } catch (error) {
      toast.error(error instanceof ApiError ? error.message : "Could not delete the file.");
    } finally {
      setBusy(false);
    }
  }

  const replacing = files?.some((f) => f.file_name === name.trim().toLowerCase()) ?? false;
  const full = (files?.length ?? 0) >= MAX_FILES;
  /* At the limit a file can still be chosen, because it may be a replacement. */
  const blocked = full && !replacing;

  return (
    <>
      <header className={section.head}>
        <div className={section.headText}>
          <h2>SEO files</h2>
          <p className={section.headNote}>
            Upload sitemap.xml and any other XML file search engines should find. Each file is served from the site
            root under its own name, e.g. /sitemap.xml. Uploading an existing name replaces it.
          </p>
        </div>
      </header>

      {failure ? <ErrorState message={failure} onRetry={() => void load()} /> : null}
      {files === null && !failure ? <Skeleton rows={3} /> : null}

      {files && files.length === 0 ? (
        <EmptyState title="No files yet" body="Choose an .xml file below to upload your first one." />
      ) : null}

      {files && files.length > 0 ? (
        <ul className={styles.list}>
          {files.map((file) => (
            <li key={file.id} className={styles.item}>
              <div>
                <div className={styles.name}>{file.file_name}</div>
                <div className={styles.meta}>
                  {sizeLabel(file.size_bytes)} · updated {new Date(file.updated_at).toLocaleString()}
                </div>
              </div>
              <div className={styles.actions}>
                <button type="button" className={section.secondary} onClick={() => void show(file)}>
                  View
                </button>
                <button type="button" className={section.danger} onClick={() => setRemoving(file)}>
                  Delete
                </button>
              </div>
            </li>
          ))}
        </ul>
      ) : null}

      {preview ? (
        <>
          <p className={styles.help}>{preview.name}</p>
          <pre className={styles.preview}>{preview.content}</pre>
        </>
      ) : null}

      <div className={styles.panel}>
        <h2>Upload an XML file</h2>
        {files ? (
          <p className={styles.help}>
            {files.length} of {MAX_FILES} files used.
            {full ? " To upload, use an existing name to replace that file, or delete one first." : ""}
          </p>
        ) : null}
        <input ref={picker} type="file" accept=".xml,application/xml,text/xml" onChange={choose} hidden />
        <div>
          <button type="button" className={section.secondary} onClick={() => picker.current?.click()}>
            Choose file…
          </button>
        </div>
        {content !== null ? (
          <>
            <label className={styles.label} htmlFor="seo-file-name">
              Save as
            </label>
            <input
              id="seo-file-name"
              className={styles.input}
              value={name}
              onChange={(event) => setName(event.target.value)}
              maxLength={100}
              spellCheck={false}
            />
            <p className={styles.help}>
              {sizeLabel(new Blob([content]).size)} read.
              {replacing ? " A file with this name exists and will be replaced." : ""}
              {blocked ? " This would be a new file, and the limit is reached." : ""}
            </p>
            <div>
              <button
                type="button"
                className={section.primary}
                disabled={busy || blocked}
                onClick={() => void upload()}
              >
                {busy ? "Uploading…" : "Upload"}
              </button>
            </div>
          </>
        ) : null}
        {problem ? (
          <p className={styles.error} role="alert">
            {problem}
          </p>
        ) : null}
      </div>

      <ConfirmDialog
        open={removing !== null}
        title="Delete this file?"
        body={`${removing?.file_name ?? ""} will stop being served. This cannot be undone.`}
        confirmLabel="Delete"
        tone="danger"
        busy={busy}
        onConfirm={() => void remove()}
        onCancel={() => setRemoving(null)}
      />
    </>
  );
}
