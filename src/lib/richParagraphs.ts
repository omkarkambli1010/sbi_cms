import { isSafeHref } from "./richText";

/**
 * Converts between the stored form of a rich biography — a list of strings,
 * one per paragraph, in the CMS's light markup (**bold**, *italic*,
 * [text](link), "- " bullets) — and the DOM the editor shows.
 *
 * Nothing here ever reads HTML back as markup it did not build: pasted HTML is
 * walked node by node and only bold, italic, links, paragraphs and bullets
 * survive. Styles, classes, scripts and everything else are dropped.
 */

/* --- stored → DOM --------------------------------------------------------- */

const INLINE = /\[([^\]]+)\]\(([^)]*)\)|\*\*\*([^*]+)\*\*\*|\*\*([^*]+)\*\*|\*([^*]+)\*/;

function appendInline(parent: Node, text: string) {
  const match = INLINE.exec(text);
  if (!match) {
    if (text) parent.appendChild(document.createTextNode(text));
    return;
  }

  const [whole, linkText, href, boldItalic, bold, italic] = match;
  if (match.index > 0) parent.appendChild(document.createTextNode(text.slice(0, match.index)));

  if (linkText !== undefined && isSafeHref(href)) {
    const a = document.createElement("a");
    a.setAttribute("href", href);
    appendInline(a, linkText);
    parent.appendChild(a);
  } else if (linkText !== undefined) {
    parent.appendChild(document.createTextNode(whole));
  } else if (boldItalic !== undefined) {
    const strong = document.createElement("strong");
    const em = document.createElement("em");
    em.textContent = boldItalic;
    strong.appendChild(em);
    parent.appendChild(strong);
  } else if (bold !== undefined) {
    const strong = document.createElement("strong");
    appendInline(strong, bold);
    parent.appendChild(strong);
  } else {
    const em = document.createElement("em");
    appendInline(em, italic);
    parent.appendChild(em);
  }

  appendInline(parent, text.slice(match.index + whole.length));
}

/** Fills `root` with one <p> per paragraph; consecutive "- " lines become a <ul>. */
export function paragraphsToDom(root: HTMLElement, paragraphs: string[]) {
  root.replaceChildren();
  let list: HTMLUListElement | null = null;

  for (const raw of paragraphs) {
    const bullet = /^\s*-\s+(.*)$/.exec(raw);

    if (bullet) {
      if (!list) {
        list = document.createElement("ul");
        root.appendChild(list);
      }
      const li = document.createElement("li");
      appendInline(li, bullet[1]);
      list.appendChild(li);
      continue;
    }

    list = null;
    const p = document.createElement("p");
    appendInline(p, raw);
    root.appendChild(p);
  }

  if (!root.firstChild) root.appendChild(document.createElement("p")).appendChild(document.createElement("br"));
}

/* --- DOM → stored --------------------------------------------------------- */

interface Run {
  text: string;
  bold: boolean;
  italic: boolean;
  /** Already-final markup (a link), emitted as is. */
  raw?: boolean;
}

function isBoldStyle(el: HTMLElement): boolean {
  const weight = el.style.fontWeight;
  return weight === "bold" || weight === "bolder" || (Number(weight) >= 600);
}

function collect(node: Node, bold: boolean, italic: boolean, out: Run[]) {
  if (node.nodeType === Node.TEXT_NODE) {
    const text = (node.textContent ?? "").replace(/[\r\n\t ]+/g, " ");
    if (text) out.push({ text, bold, italic });
    return;
  }
  if (node.nodeType !== Node.ELEMENT_NODE) return;

  const el = node as HTMLElement;
  const tag = el.tagName.toLowerCase();

  if (["script", "style", "head", "title", "meta", "link"].includes(tag)) return;
  if (tag === "br") {
    out.push({ text: " ", bold: false, italic: false });
    return;
  }

  if (tag === "a") {
    const href = el.getAttribute("href") ?? "";
    const inner: Run[] = [];
    el.childNodes.forEach((child) => collect(child, false, false, inner));
    const label = emit(inner).trim();
    if (label && isSafeHref(href)) out.push({ text: `[${label}](${href})`, bold, italic, raw: true });
    else if (label) el.childNodes.forEach((child) => collect(child, bold, italic, out));
    return;
  }

  /* Google Docs wraps a whole paste in <b style="font-weight:normal">, so a
     <b> only means bold when it does not say otherwise. */
  const explicitNormal = el.style.fontWeight === "normal" || el.style.fontWeight === "400";
  const nextBold =
    bold || ((tag === "strong" || tag === "b") && !explicitNormal) || isBoldStyle(el);
  const nextItalic = italic || tag === "em" || tag === "i" || el.style.fontStyle === "italic";

  el.childNodes.forEach((child) => collect(child, nextBold, nextItalic, out));
}

/** Runs → markup. Whitespace is kept outside the marks so `**a **` never happens. */
function emit(runs: Run[]): string {
  const merged: Run[] = [];
  for (const run of runs) {
    const last = merged[merged.length - 1];
    if (last && !last.raw && !run.raw && last.bold === run.bold && last.italic === run.italic) {
      last.text += run.text;
    } else {
      merged.push({ ...run });
    }
  }

  return merged
    .map((run) => {
      if (!run.bold && !run.italic) return run.text;
      const lead = /^\s*/.exec(run.text)![0];
      const trail = /\s*$/.exec(run.text)![0];
      const core = run.text.trim();
      if (!core) return run.text;
      const mark = run.bold && run.italic ? "***" : run.bold ? "**" : "*";
      return `${lead}${mark}${core}${mark}${trail}`;
    })
    .join("");
}

const BLOCKS = new Set(["p", "div", "h1", "h2", "h3", "h4", "h5", "h6", "blockquote", "pre", "section", "article", "tr"]);

function inlineOf(node: Node): string {
  const runs: Run[] = [];
  if (node.nodeType === Node.ELEMENT_NODE) node.childNodes.forEach((c) => collect(c, false, false, runs));
  else collect(node, false, false, runs);
  return emit(runs).replace(/\s+/g, " ").trim();
}

function blocksOf(node: Node, out: string[]) {
  let pending: Node[] = [];

  const flush = () => {
    if (pending.length === 0) return;
    const holder = document.createElement("div");
    pending.forEach((n) => holder.appendChild(n.cloneNode(true)));
    const text = inlineOf(holder);
    if (text) out.push(text);
    pending = [];
  };

  node.childNodes.forEach((child) => {
    const tag = child.nodeType === Node.ELEMENT_NODE ? (child as HTMLElement).tagName.toLowerCase() : "";

    if (tag === "ul" || tag === "ol") {
      flush();
      child.childNodes.forEach((li) => {
        const text = inlineOf(li);
        if (text) out.push(`- ${text}`);
      });
    } else if (tag === "table" || tag === "tbody" || tag === "thead") {
      flush();
      blocksOf(child, out);
    } else if (BLOCKS.has(tag)) {
      flush();
      /* A block can hold further blocks or lists (a <div> around several <p>). */
      const nested = Array.from(child.childNodes).some(
        (c) =>
          c.nodeType === Node.ELEMENT_NODE &&
          (BLOCKS.has((c as HTMLElement).tagName.toLowerCase()) || ["ul", "ol"].includes((c as HTMLElement).tagName.toLowerCase())),
      );
      if (nested) blocksOf(child, out);
      else {
        const text = inlineOf(child);
        if (text) out.push(text);
      }
    } else {
      pending.push(child);
    }
  });

  flush();
}

/** The paragraphs an editor or a pasted document holds, as stored strings. */
export function domToParagraphs(root: Node): string[] {
  const out: string[] = [];
  blocksOf(root, out);
  return out;
}

/** Pasted HTML → paragraphs, via an inert document so nothing runs or loads. */
export function htmlToParagraphs(html: string): string[] {
  const doc = new DOMParser().parseFromString(html, "text/html");
  return domToParagraphs(doc.body);
}

/** Pasted plain text → paragraphs: blank-line separated, else one per line. */
export function textToParagraphs(text: string): string[] {
  const normal = text.replace(/\r\n?/g, "\n").trim();
  const chunks = /\n\s*\n/.test(normal) ? normal.split(/\n\s*\n/) : normal.split("\n");
  return chunks.map((c) => c.replace(/\s*\n\s*/g, " ").trim()).filter(Boolean);
}
