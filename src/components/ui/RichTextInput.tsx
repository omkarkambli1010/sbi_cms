"use client";

import { useRef } from "react";

import { renderRichText } from "@/lib/richText";

import styles from "./field.module.css";

/**
 * A textarea with Bold, Italic, Link and Bullet buttons and a live preview.
 * The buttons only type the markup, so what is saved is what is on screen.
 */

const TOOLS = ["Bold", "Italic", "Link", "Bullet"] as const;
type Tool = (typeof TOOLS)[number];

interface RichTextInputProps {
  id: string;
  value: string;
  invalid: boolean;
  describedBy: string;
  onChange: (value: string) => void;
}

export default function RichTextInput({
  id,
  value,
  invalid,
  describedBy,
  onChange,
}: RichTextInputProps) {
  const ref = useRef<HTMLTextAreaElement>(null);

  /** Replaces the selection, then selects `[from, to)` of the replacement. */
  function replace(start: number, end: number, text: string, from: number, to: number) {
    onChange(value.slice(0, start) + text + value.slice(end));
    /* After React has written the new value, or the selection is lost. */
    requestAnimationFrame(() => {
      ref.current?.focus();
      ref.current?.setSelectionRange(start + from, start + to);
    });
  }

  function selection() {
    const start = ref.current?.selectionStart ?? value.length;
    const end = ref.current?.selectionEnd ?? value.length;
    return { start, end, picked: value.slice(start, end) };
  }

  function wrap(mark: string, placeholder: string) {
    const { start, end, picked } = selection();
    const body = picked || placeholder;
    replace(start, end, `${mark}${body}${mark}`, mark.length, mark.length + body.length);
  }

  function link() {
    const { start, end, picked } = selection();
    const body = picked || "link text";
    const address = "https://";
    const from = body.length + 3;
    replace(start, end, `[${body}](${address})`, from, from + address.length);
  }

  function bullet() {
    const { start, end } = selection();
    const lineStart = value.lastIndexOf("\n", start - 1) + 1;
    const block = value
      .slice(lineStart, end)
      .split("\n")
      .map((line) => (line.startsWith("- ") ? line : `- ${line}`))
      .join("\n");
    replace(lineStart, end, block, block.length, block.length);
  }

  /* Dispatched from the click, so the ref is only ever read in a handler. */
  function run(tool: Tool) {
    if (tool === "Bold") wrap("**", "bold text");
    else if (tool === "Italic") wrap("*", "italic text");
    else if (tool === "Link") link();
    else bullet();
  }

  return (
    <div className={styles.lines}>
      <div className={styles.tools} role="toolbar" aria-label="Formatting">
        {TOOLS.map((tool) => (
          <button key={tool} type="button" className={styles.lineButton} onClick={() => run(tool)}>
            {tool}
          </button>
        ))}
      </div>

      <textarea
        ref={ref}
        id={id}
        className={`${styles.input} ${styles.textarea} ${invalid ? styles.invalid : ""}`}
        value={value}
        rows={6}
        aria-describedby={describedBy || undefined}
        aria-invalid={invalid ? true : undefined}
        onChange={(event) => onChange(event.target.value)}
      />

      {value.trim() ? (
        <div className={styles.preview} aria-label="Preview">
          {renderRichText(value)}
        </div>
      ) : null}
    </div>
  );
}
