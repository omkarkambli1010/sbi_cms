/**
 * What each image slot accepts.
 *
 * Every rule is measured from the artwork the marketing site ships for that
 * slot (corporate-web-rev/public/figma): the pixel size there is the design
 * size, and the site lays the box out to that ratio. An upload of another
 * shape would be cropped or would push the layout, so it is refused here.
 *
 * No imports, so the rules can be checked outside the app.
 */

export type ImageSlot =
  | "header-logo"
  | "footer-logo"
  | "social-share"
  | "home-hero"
  | "kpi-icon"
  | "bento"
  | "offering"
  | "purpose"
  | "platform-panel"
  | "research-cover"
  | "news"
  | "lesson"
  | "app-banner"
  | "about-hero"
  | "value-icon"
  | "award-logo"
  | "award-detail"
  | "csr-photo"
  | "life-photo"
  | "leader-photo";

interface Shape {
  /** Design size in pixels. Fixes the ratio, and is the size to aim for. */
  readonly width: number;
  readonly height: number;
  /** Narrowest raster that stays sharp; half the design size when omitted. */
  readonly minWidth?: number;
}

export interface ImageSpec {
  /** Any one of these shapes is accepted. */
  readonly shapes?: readonly Shape[];
  /** For slots whose box takes a span of shapes: width ÷ height, low to high. */
  readonly range?: { readonly min: number; readonly max: number; readonly minWidth: number; readonly advice: string };
}

export interface ImageSize {
  readonly width: number;
  readonly height: number;
  /** SVG: scales without loss, so only the ratio matters. */
  readonly vector: boolean;
}

export const IMAGE_TYPES: readonly string[] = [
  "image/png",
  "image/jpeg",
  "image/webp",
  "image/gif",
  "image/svg+xml",
  "image/avif",
];

/** The backend's default CMS_MEDIA_MAX_BYTES. */
export const MAX_IMAGE_BYTES = 5 * 1024 * 1024;

/* Ratios within this of the design are the same shape after rounding. */
const TOLERANCE = 0.02;

const shape = (width: number, height: number, minWidth?: number): Shape => ({ width, height, minWidth });

const BENTO: Record<string, Shape> = {
  "margin-trading": shape(878, 664),
  nri: shape(1066, 362),
  support: shape(512, 532),
  baskets: shape(1510, 468),
};

const KPI: Record<string, Shape> = {
  rating: shape(31, 30),
  /* Drawn 80px wide on the page. */
  logo: shape(960, 422, 160),
};

const SPECS: Record<ImageSlot, ImageSpec> = {
  "header-logo": { shapes: [shape(175, 42, 175)] },
  "footer-logo": { shapes: [shape(147, 35, 147)] },
  /* The site declares no size of its own; this is what link previews expect. */
  "social-share": { shapes: [shape(1200, 630)] },
  "home-hero": { shapes: [shape(828, 1116)] },
  "kpi-icon": { shapes: Object.values(KPI) },
  bento: { shapes: Object.values(BENTO) },
  /* Loan cards and insurance cards use different boxes. */
  offering: { shapes: [shape(421, 237), shape(328, 205)] },
  purpose: { shapes: [shape(620, 348)] },
  "platform-panel": { shapes: [shape(1512, 850)] },
  "research-cover": { shapes: [shape(620, 366)] },
  news: { shapes: [shape(1288, 732, 508)] },
  lesson: { shapes: [shape(620, 348)] },
  "app-banner": { shapes: [shape(1600, 1200)] },
  "about-hero": { shapes: [shape(1310, 2708, 335)] },
  "value-icon": { shapes: [shape(60, 60, 60)] },
  "award-logo": { range: { min: 1.2, max: 3, minWidth: 240, advice: "a landscape logo" } },
  "award-detail": { range: { min: 1.3, max: 2.2, minWidth: 800, advice: "a wide landscape image, about 1200×675 px" } },
  "csr-photo": { shapes: [shape(580, 380)] },
  "life-photo": { shapes: [shape(554, 312, 500), shape(501, 321, 500), shape(501, 375, 500)] },
  /* Shown in a square box, cropped from the top. */
  "leader-photo": { range: { min: 0.75, max: 1.2, minWidth: 328, advice: "square, about 842×842 px" } },
};

/** The rule for a slot, narrowed by the row being edited where it decides the box. */
export function resolveSpec(slot: ImageSlot, values?: Record<string, unknown>): ImageSpec {
  const byRow =
    slot === "bento" ? BENTO[String(values?.card_key)] : slot === "kpi-icon" ? KPI[String(values?.kind)] : undefined;

  return byRow ? { shapes: [byRow] } : SPECS[slot];
}

const minWidthOf = (s: Shape) => s.minWidth ?? Math.ceil(s.width / 2);
const minHeightOf = (s: Shape) => Math.floor((minWidthOf(s) * s.height) / s.width);

export function describeSpec(spec: ImageSpec): string {
  if (spec.range) {
    const { min, max, minWidth, advice } = spec.range;
    return `${advice}; width ÷ height between ${min} and ${max}, at least ${minWidth} px wide`;
  }

  return (spec.shapes ?? [])
    .map((s) =>
      minWidthOf(s) === s.width
        ? `${s.width}×${s.height} px or larger`
        : `${s.width}×${s.height} px (at least ${minWidthOf(s)}×${minHeightOf(s)})`,
    )
    .join(" or ");
}

/** Why this picture cannot go in the slot, or null when it can. */
export function checkImage(spec: ImageSpec, size: ImageSize): string | null {
  const { width, height, vector } = size;
  if (!(width > 0 && height > 0)) return "Could not read the size of that image.";

  const ratio = width / height;
  const found = `That image is ${Math.round(width)}×${Math.round(height)}.`;
  const wanted = `This slot needs ${describeSpec(spec)}.`;

  if (spec.range) {
    const { min, max, minWidth } = spec.range;
    if (ratio < min * (1 - TOLERANCE) || ratio > max * (1 + TOLERANCE)) return `Wrong shape. ${found} ${wanted}`;
    return !vector && width < minWidth ? `Too small. ${found} ${wanted}` : null;
  }

  const fits = (spec.shapes ?? []).filter((s) => Math.abs(ratio / (s.width / s.height) - 1) <= TOLERANCE);
  if (fits.length === 0) return `Wrong shape. ${found} ${wanted}`;

  return !vector && fits.every((s) => width < minWidthOf(s)) ? `Too small. ${found} ${wanted}` : null;
}

/**
 * An SVG's own size. Read from the markup because a browser reports 0 or a
 * 300×150 placeholder for a file that only declares a viewBox.
 */
export function svgSize(markup: string): { width: number; height: number } {
  const tag = /<svg\b[^>]*>/i.exec(markup)?.[0] ?? "";
  const attribute = (name: string) => {
    const found = new RegExp(`\\s${name}\\s*=\\s*["']\\s*([\\d.]+)(?:px)?\\s*["']`, "i").exec(tag);
    return found ? Number(found[1]) : 0;
  };

  const width = attribute("width");
  const height = attribute("height");
  if (width && height) return { width, height };

  const box = /\sviewBox\s*=\s*["']([^"']+)["']/i.exec(tag)?.[1].trim().split(/[\s,]+/).map(Number);
  return box?.length === 4 ? { width: box[2], height: box[3] } : { width: 0, height: 0 };
}
