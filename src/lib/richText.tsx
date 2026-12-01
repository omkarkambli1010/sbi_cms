import type { ReactNode } from "react";

/**
 * The CMS's rich text: **bold**, *italic*, [text](link) and "- " bullets.
 *
 * Stored as typed. It is turned into React elements, never into an HTML
 * string, so nothing an editor pastes can become markup or script. The
 * backend rejects unsafe link targets on save; `isSafeHref` repeats that here
 * so the preview never offers one as a live link while it is being typed.
 */

const SCHEMES = new Set(["http:", "https:", "mailto:", "tel:"]);

export function isSafeHref(href: string): boolean {
  if (!href || /\s/.test(href) || /^[/\\]{2}/.test(href) || href.startsWith("/\\")) return false;

  try {
    return SCHEMES.has(new URL(href, "https://sbisecurities.in").protocol);
  } catch {
    return false;
  }
}

const INLINE = /\[([^\]]+)\]\(([^)]*)\)|\*\*([^*]+)\*\*|\*([^*]+)\*/;

function inline(text: string, key: string): ReactNode[] {
  const match = INLINE.exec(text);
  if (!match) return text ? [text] : [];

  const [whole, linkText, href, bold, italic] = match;
  const before = text.slice(0, match.index);
  const after = text.slice(match.index + whole.length);
  const id = `${key}-${match.index}`;

  const node =
    linkText !== undefined ? (
      isSafeHref(href) ? (
        <a key={id} href={href} target="_blank" rel="noopener noreferrer">
          {inline(linkText, id)}
        </a>
      ) : (
        whole
      )
    ) : bold !== undefined ? (
      <strong key={id}>{inline(bold, id)}</strong>
    ) : (
      <em key={id}>{inline(italic, id)}</em>
    );

  return [...(before ? [before] : []), node, ...inline(after, `${id}a`)];
}

/** Consecutive "- " lines make a list; other lines are paragraphs. */
export function renderRichText(source: string): ReactNode[] {
  const out: ReactNode[] = [];
  let bullets: ReactNode[] = [];

  const flush = () => {
    if (bullets.length === 0) return;
    out.push(<ul key={`list-${out.length}`}>{bullets}</ul>);
    bullets = [];
  };

  source.split(/\r?\n/).forEach((line, index) => {
    const bullet = /^\s*-\s+(.*)$/.exec(line);

    if (bullet) {
      bullets.push(<li key={index}>{inline(bullet[1], `l${index}`)}</li>);
      return;
    }

    flush();
    if (line.trim()) out.push(<p key={index}>{inline(line, `p${index}`)}</p>);
  });

  flush();
  return out;
}
