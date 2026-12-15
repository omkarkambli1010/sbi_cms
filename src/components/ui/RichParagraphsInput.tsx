"use client";

import { useEffect, useRef, useState } from "react";

import { isSafeHref } from "@/lib/richText";
import {
  domToParagraphs,
  htmlToParagraphs,
  paragraphsToDom,
  textToParagraphs,
} from "@/lib/richParagraphs";

import styles from "./field.module.css";

/**
 * A word-processor style editor for a list of paragraphs (a leader's
 * biography): bold, italic, links and bullets from a toolbar or the usual
 * shortcuts, and pasting from Word, Google Docs or a web page keeps those four
 * and drops everything else.
 *
 * What is stored is still a list of strings in the CMS's light markup, never
 * HTML, so the public site and the database are unchanged. The editable area
 * is rebuilt from that list, and the list is rebuilt from the area on every
 * edit.
 */

interface RichParagraphsInputProps {
  id: string;
  value: string[];
  invalid: boolean;
  describedBy: string;
  onChange: (paragraphs: string[]) => void;
}

const same = (a: string[], b: string[]) => a.length === b.length && a.every((s, i) => s === b[i]);

export default function RichParagraphsInput({
  id,
  value,
  invalid,
  describedBy,
  onChange,
}: RichParagraphsInputProps) {
  const ref = useRef<HTMLDivElement>(null);
  /* What this editor last reported, so an echo of it does not rebuild the
     area and throw the caret to the start. */
  const reported = useRef<string[] | null>(null);
  const savedRange = useRef<Range | null>(null);
  const [linking, setLinking] = useState(false);
  const [address, setAddress] = useState("https://");
  const [linkError, setLinkError] = useState("");

  useEffect(() => {
    const root = ref.current;
    if (!root) return;
    if (reported.current && same(reported.current, value)) return;
    paragraphsToDom(root, value);
    reported.current = value;
  }, [value]);

  function report() {
    const root = ref.current;
    if (!root) return;
    const next = domToParagraphs(root);
    reported.current = next;
    onChange(next);
  }

  function command(name: string, arg?: string) {
    ref.current?.focus();
    document.execCommand(name, false, arg);
    report();
  }

  function insertParagraphs(paragraphs: string[]) {
    if (paragraphs.length === 0) return;
    const holder = document.createElement("div");
    paragraphsToDom(holder, paragraphs);
    ref.current?.focus();
    /* Built from our own nodes, so the string holds only p, ul, li, strong, em
       and a. Going through execCommand keeps the browser's undo history. */
    document.execCommand("insertHTML", false, holder.innerHTML);
    report();
  }

  function onPaste(event: React.ClipboardEvent<HTMLDivElement>) {
    event.preventDefault();
    const html = event.clipboardData.getData("text/html");
    const text = event.clipboardData.getData("text/plain");
    const paragraphs = html ? htmlToParagraphs(html) : [];
    insertParagraphs(paragraphs.length > 0 ? paragraphs : textToParagraphs(text));
  }

  function onKeyDown(event: React.KeyboardEvent<HTMLDivElement>) {
    /* Underline has no stored form here, and the browser would otherwise add
       markup the site cannot show. */
    if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "u") event.preventDefault();
  }

  function openLink() {
    const selection = window.getSelection();
    if (selection && selection.rangeCount > 0 && ref.current?.contains(selection.anchorNode)) {
      savedRange.current = selection.getRangeAt(0).cloneRange();
    }
    setLinkError("");
    setLinking(true);
  }

  function applyLink() {
    const href = address.trim();
    if (!isSafeHref(href)) {
      setLinkError("Use a full address starting with https://, mailto: or tel:");
      return;
    }
    ref.current?.focus();
    const selection = window.getSelection();
    if (savedRange.current && selection) {
      selection.removeAllRanges();
      selection.addRange(savedRange.current);
    }
    document.execCommand("createLink", false, href);
    setLinking(false);
    setAddress("https://");
    report();
  }

  /* mousedown would move focus off the text and lose the selection the button
     is meant to act on. */
  const keepSelection = (event: React.MouseEvent) => event.preventDefault();

  return (
    <div className={styles.lines}>
      <div className={styles.tools} role="toolbar" aria-label="Formatting">
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={() => command("bold")}>
          <strong>B</strong> Bold
        </button>
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={() => command("italic")}>
          <em>I</em> Italic
        </button>
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={openLink}>
          Link
        </button>
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={() => command("unlink")}>
          Remove link
        </button>
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={() => command("insertUnorderedList")}>
          Bullets
        </button>
        <button type="button" className={styles.lineButton} onMouseDown={keepSelection} onClick={() => command("removeFormat")}>
          Clear formatting
        </button>
      </div>

      {linking ? (
        <div className={styles.lineRow}>
          <input
            className={styles.input}
            value={address}
            aria-label="Link address"
            onChange={(event) => setAddress(event.target.value)}
            onKeyDown={(event) => {
              if (event.key === "Enter") {
                event.preventDefault();
                applyLink();
              }
            }}
            autoFocus
          />
          <button type="button" className={styles.lineButton} onClick={applyLink}>
            Apply
          </button>
          <button type="button" className={styles.lineButton} onClick={() => setLinking(false)}>
            Cancel
          </button>
        </div>
      ) : null}
      {linking && linkError ? <p className={styles.error}>{linkError}</p> : null}

      <div
        ref={ref}
        id={id}
        className={`${styles.input} ${styles.editor} ${invalid ? styles.invalid : ""}`}
        contentEditable
        suppressContentEditableWarning
        role="textbox"
        aria-multiline="true"
        aria-describedby={describedBy || undefined}
        aria-invalid={invalid ? true : undefined}
        onInput={report}
        onPaste={onPaste}
        onKeyDown={onKeyDown}
        onFocus={() => document.execCommand("defaultParagraphSeparator", false, "p")}
      />
    </div>
  );
}
