"use client";

import { useEffect, useRef, useState } from "react";

import { api, ApiError } from "@/lib/apiClient";
import { checkImage, describeSpec, IMAGE_TYPES, MAX_IMAGE_BYTES, type ImageSpec } from "@/lib/imageSpec";
import { measureFile } from "@/lib/measureImage";
import { previewUrl } from "@/lib/mediaUrl";

import styles from "./mediaPicker.module.css";

/**
 * Uploading an image, without leaving the form. Pictures are uploaded, not
 * picked from the library.
 *
 * Shows what is currently set rather than an id, because "17" tells an editor
 * nothing about whether the right picture is attached.
 */

export interface MediaAsset {
  id: number;
  url: string;
  file_name: string;
  alt_text: string;
  folder: string;
  mime_type: string;
}

interface MediaPickerProps {
  value: number | null;
  onChange: (id: number | null) => void;
  /** The size the slot takes. Without one, any image is accepted. */
  spec?: ImageSpec;
}

export default function MediaPicker({ value, onChange, spec }: MediaPickerProps) {
  const [fetched, setFetched] = useState<MediaAsset | null>(null);
  const [looked, setLooked] = useState<number | null>(null);

  /* Derived rather than stored: clearing the field must not need a second
     state update, and a stale asset must never show under a new id. */
  const current = value !== null && fetched?.id === value ? fetched : null;
  const looking = value !== null && current === null && looked !== value;

  useEffect(() => {
    if (value === null) return;

    let cancelled = false;

    api
      .get<{ asset: MediaAsset }>(`/admin/media/get-media/${value}`)
      .then((data) => {
        /* pg returns BIGINT as a string, so normalise before the identity
           check below — "17" === 17 is false, and the picker would report a
           perfectly good image as missing. */
        if (!cancelled) setFetched({ ...data.asset, id: Number(data.asset.id) });
      })
      .catch(() => {
        /* A reference to a deleted asset reads as "image missing" rather than
           breaking the form; the editor can pick a replacement. */
      })
      .finally(() => {
        if (!cancelled) setLooked(value);
      });

    return () => {
      cancelled = true;
    };
  }, [value]);

  const [uploading, setUploading] = useState(false);
  const [problem, setProblem] = useState<string | null>(null);
  const input = useRef<HTMLInputElement>(null);

  /* An upload finishes after the editor may have typed in other fields, and
     the onChange captured at click time would write those edits away. */
  const latestChange = useRef(onChange);
  const mounted = useRef(true);
  useEffect(() => {
    latestChange.current = onChange;
  });
  useEffect(() => {
    mounted.current = true;
    return () => {
      mounted.current = false;
    };
  }, []);

  function attach(asset: MediaAsset) {
    const id = Number(asset.id);
    setFetched({ ...asset, id });
    setLooked(id);
    setProblem(null);
    latestChange.current(id);
  }

  async function upload(file: File) {
    setProblem(null);

    if (!IMAGE_TYPES.includes(file.type)) {
      setProblem("Upload a PNG, JPG, WebP, GIF, AVIF or SVG file.");
      return;
    }
    if (file.size > MAX_IMAGE_BYTES) {
      setProblem(`That file is larger than ${MAX_IMAGE_BYTES / 1024 / 1024} MB.`);
      return;
    }

    setUploading(true);
    try {
      const refusal = spec ? checkImage(spec, await measureFile(file)) : null;
      if (refusal) {
        setProblem(refusal);
        return;
      }

      const form = new FormData();
      form.set("file", file);
      const asset = await api.upload<MediaAsset>("/admin/media/upload-media", form);
      if (mounted.current) attach(asset);
    } catch (error) {
      setProblem(
        error instanceof ApiError ? (error.fields.file ?? error.message) : "Upload failed. Try again.",
      );
    } finally {
      setUploading(false);
    }
  }

  return (
    <div className={styles.picker}>
      <div className={styles.preview}>
        {current ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img src={previewUrl(current.url)} alt="" />
        ) : (
          <span className={styles.blank}>
            {looking ? "Loading" : value ? "Image missing" : "No image"}
          </span>
        )}
      </div>

      <div className={styles.meta}>
        <span className={styles.name}>{current?.file_name ?? "Nothing chosen"}</span>

        <div className={styles.actions}>
          <button
            type="button"
            className={styles.action}
            disabled={uploading}
            onClick={() => input.current?.click()}
          >
            {uploading ? "Uploading…" : "Upload file"}
          </button>
          {value ? (
            <button
              type="button"
              className={styles.action}
              onClick={() => {
                setProblem(null);
                onChange(null);
              }}
            >
              Clear
            </button>
          ) : null}
        </div>

        <input
          ref={input}
          type="file"
          accept={IMAGE_TYPES.join(",")}
          hidden
          onChange={(event) => {
            const file = event.target.files?.[0];
            /* Cleared so choosing the same file again still fires. */
            event.target.value = "";
            if (file) void upload(file);
          }}
        />

        <p className={styles.hint}>
          {spec ? `Size: ${describeSpec(spec)}. ` : ""}PNG, JPG, WebP, GIF, AVIF or SVG, up to{" "}
          {MAX_IMAGE_BYTES / 1024 / 1024} MB.
        </p>
        {problem ? (
          <p className={styles.problem} role="alert">
            {problem}
          </p>
        ) : null}
      </div>

    </div>
  );
}
