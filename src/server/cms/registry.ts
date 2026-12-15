/**
 * The one description of what the home page's folds contain.
 *
 * Two things read this file and they must never disagree:
 *
 *   - the API, which turns `/admin/home/<section>/<collection>` into a
 *     stored-function call, and
 *   - the dashboard, which decides from it which tabs a section screen shows
 *     and which inputs each drawer renders.
 *
 * Keeping them in one table is the point. A screen that offers a field the API
 * will not save, or an API that accepts one no screen can set, is the failure
 * this prevents.
 *
 * It is also the security boundary for the two dynamic path segments. Neither
 * `[section]` nor `[collection]` is ever interpolated into SQL: they are keys
 * into this object, and a pair that is not here is a 404 before the database
 * is touched. `fnPrefix` is a literal written in this file, so the function
 * name `callFunction` receives is always one of a fixed set — which is what
 * makes its `^cms\.[a-z_]+$` guard a second lock rather than the only one.
 *
 * This module is deliberately free of `server-only`: the dashboard's client
 * components import the field definitions to build their forms. It contains no
 * secrets and no database access — only names and labels.
 */

import type { ImageSlot } from "@/lib/imageSpec";

/* --- field descriptions --------------------------------------------------- */

export type FieldKind =
  | "text"
  | "textarea"
  /* Bold, italic, links and bullet lists, written as light markup. No HTML is
     ever stored; see src/lib/richText.ts. */
  | "richtext"
  | "lines"
  /* A list of paragraphs written in a word-processor style editor (a leader's
     biography). Stored like `lines`, each string in the light markup. */
  | "richparagraphs"
  | "slug"
  /* A link. Validated for scheme, not just length: a `javascript:` href
     stored here would execute on the public site. */
  | "href"
  | "number"
  | "boolean"
  | "media"
  | "date"
  | "datetime"
  | "select"
  /* Several options at once, stored as a list of the chosen option strings.
     Used by the inner pages (a leader's tabs, a sector's exchanges). */
  | "multiselect";

export interface FieldDef {
  /** Matches the stored function's parameter, minus the `p_` prefix. */
  readonly name: string;
  readonly label: string;
  readonly kind: FieldKind;
  readonly required?: boolean;
  /** For `select`. The stored function constrains the same set. */
  readonly options?: readonly string[];
  readonly help?: string;
  readonly max?: number;
  /** For `media`: which size rule an upload is held to. */
  readonly image?: ImageSlot;
}

/**
 * How a row's parent is found.
 *
 *   section — the fold's own `page_sections` row; the API resolves it
 *   tab / card / plan / hero — an id the caller supplies, belonging to a row
 *     the same screen listed a moment earlier
 *   none — a global list with no parent (the footer's legal blocks, the stock
 *     index) which lists and reorders across the whole table
 */
export type ParentKind = "section" | "tab" | "card" | "plan" | "hero" | "none";

export interface CollectionDef {
  /** The URL segment, and the dashboard tab's identity. */
  readonly key: string;
  readonly label: string;
  /** `cms.<fnPrefix>_create`, `_get`, `_list`, `_update`, `_delete`, … */
  readonly fnPrefix: string;
  readonly parent: ParentKind;
  readonly fields: readonly FieldDef[];
  /**
   * Argument order for `_create`, after the parent id. Written out rather than
   * derived, because `_create` and `_update` genuinely differ: a key chosen
   * once at creation comes first, `display_order` comes last, and news puts
   * `is_lead` in the middle of one and not in the other. Deriving one from the
   * other would be guessing at the SQL from the TypeScript.
   */
  readonly createArgs: readonly string[];
  /** Argument order for `_update`, after the id. */
  readonly updateArgs: readonly string[];
  /**
   * Routine arguments the BRD no longer asks for. They stay in the argument
   * lists (the routines still take them) but are not fields: the dashboard
   * does not show them and the API sends NULL.
   */
  readonly retired?: readonly string[];
  /** Extra verbs beyond the seven, e.g. news's single lead item. */
  readonly extraActions?: readonly string[];
  /** Set when the page shows only the first `limit` active rows, in list
   *  order. The dashboard then shows each row's place instead of a plain
   *  on/off state. */
  readonly onPage?: OnPage;
}

export interface OnPage {
  readonly limit: number;
  /** The first row renders as the large card. */
  readonly leadFirst?: boolean;
  /** Said above the list, so the rule is known before it is hit. */
  readonly note: string;
}

export interface SectionDef {
  readonly key: string;
  readonly label: string;
  /** False for folds whose shell is not a `section_blocks` row. */
  readonly hasBlock: boolean;
  readonly collections: readonly CollectionDef[];
  /** A singleton edited on the Section tab instead of a collection. */
  readonly singleton?: "sticky-nudge" | "hero";
}

/* --- fields used by more than one collection ------------------------------ */

const DISPLAY_ORDER = "display_order";

const f = {
  title: { name: "title", label: "Title", kind: "text", required: true },
  lede: { name: "lede", label: "Lede", kind: "textarea" },
  href: { name: "href", label: "Link", kind: "href" },
  ctaLabel: { name: "cta_label", label: "Button label", kind: "text" },
  ctaHref: { name: "cta_href", label: "Button link", kind: "href" },
  ctaNewTab: { name: "cta_new_tab", label: "Open link in a new window", kind: "boolean" },
} as const satisfies Record<string, FieldDef>;

/* --- the folds ------------------------------------------------------------ */

const HERO: SectionDef = {
  key: "hero",
  label: "Hero",
  hasBlock: false,
  singleton: "hero",
  collections: [
    {
      key: "lines",
      label: "Sub-heading (rotating)",
      fnPrefix: "hero_line",
      parent: "hero",
      fields: [
        { name: "line_1", label: "First line", kind: "text", required: true },
        { name: "line_2", label: "Second line", kind: "text" },
      ],
      createArgs: ["line_1", "line_2"],
      updateArgs: ["line_1", "line_2"],
    },
    {
      key: "kpis",
      label: "Banner cards",
      fnPrefix: "hero_kpi",
      parent: "hero",
      fields: [
        {
          name: "kpi_key",
          label: "Key",
          kind: "slug",
          required: true,
          help: "Set once. The public payload keys the tile by this.",
        },
        {
          name: "kind",
          label: "Ornament",
          kind: "select",
          options: ["value", "rating", "logo"],
          required: true,
          help: "Plain value, a rating star, or the SBI lockup.",
        },
        { name: "value", label: "Value", kind: "text", help: "Blank is allowed only for a logo tile." },
        { name: "label", label: "Label", kind: "text", required: true },
        { name: "icon_media_id", label: "Icon", kind: "media", image: "kpi-icon" },
      ],
      createArgs: ["kpi_key", "kind", "value", "label", "icon_media_id"],
      /* kpi_key and kind are creation-time decisions; hero_kpi_update takes
         neither, so neither appears here. */
      updateArgs: ["value", "label", "icon_media_id"],
    },
  ],
};

/* Not managed in the CMS for now: the website's frontend binds this data
   straight from the CMOTS API. To bring it back, uncomment this block and its
   two entries further down, make cms.section_in_cms() (migration 021) allow
   the key again, and run `node scripts/sync-registry.mjs`. */
// const MARKET_PULSE: SectionDef = {
//   key: "market-pulse",
//   label: "Market Pulse",
//   hasBlock: true,
//   collections: [
//     {
//       key: "tickers",
//       label: "Ticker rows",
//       fnPrefix: "ticker",
//       parent: "section",
//       fields: [
//         { name: "name", label: "Instrument", kind: "text", required: true },
//         { name: "price", label: "Price", kind: "text" },
//         { name: "change", label: "Change", kind: "text" },
//         {
//           name: "direction",
//           label: "Direction",
//           kind: "select",
//           options: ["up", "down"],
//           required: true,
//           help: "Chooses the up or down caret.",
//         },
//       ],
//       createArgs: ["name", "price", "change", "direction", DISPLAY_ORDER],
//       updateArgs: ["name", "price", "change", "direction"],
//     },
//   ],
// };

const BENTO: SectionDef = {
  key: "bento",
  label: "Explore our world",
  hasBlock: true,
  collections: [
    {
      key: "cards",
      label: "Cards",
      fnPrefix: "bento_card",
      parent: "section",
      onPage: {
        limit: 4,
        note: "The page shows the first 4 active cards in this order, and card size follows position. To swap a card, show the new one first, then hide the old one.",
      },
      fields: [
        { name: "card_key", label: "Key", kind: "slug", required: true },
        {
          name: "title_lines",
          label: "Card text (H3)",
          kind: "lines",
          help: "The design breaks these deliberately — one line per row.",
        },
        f.href,
        { name: "leverage_upto", label: "Leverage — lead word", kind: "text" },
        { name: "leverage_value", label: "Leverage — value", kind: "text" },
        { name: "leverage_label", label: "Leverage — label", kind: "text" },
        { name: "art_media_id", label: "Artwork", kind: "media", image: "bento" },
      ],
      createArgs: [
        "card_key",
        "title_lines",
        "href",
        "leverage_upto",
        "leverage_value",
        "leverage_label",
        "art_media_id",
        "art_secondary_media_id",
        DISPLAY_ORDER,
      ],
      updateArgs: [
        "title_lines",
        "href",
        "leverage_upto",
        "leverage_value",
        "leverage_label",
        "art_media_id",
        "art_secondary_media_id",
      ],
      retired: ["art_secondary_media_id"],
    },
    {
      key: "stats",
      label: "Stats",
      fnPrefix: "stat",
      parent: "section",
      fields: [
        { name: "value", label: "Value", kind: "text", required: true },
        { name: "label", label: "Label", kind: "text" },
        { name: "label_lines", label: "Label lines", kind: "lines" },
      ],
      createArgs: [
        "value",
        "label",
        "label_lines",
        "description",
        "icon_media_id",
        "owner_key",
        DISPLAY_ORDER,
      ],
      updateArgs: ["value", "label", "label_lines", "description", "icon_media_id"],
      retired: ["description", "icon_media_id", "owner_key"],
    },
  ],
};

/** The tab strip five folds share. Identical everywhere but Platform. */
function tabsCollection(): CollectionDef {
  const fields: FieldDef[] = [
    { name: "tab_key", label: "Key", kind: "slug", required: true },
    { name: "label", label: "Label", kind: "text", required: true },
  ];

  /* The argument lists do not vary: cms.tab_create and cms.tab_update take the
     transition columns for every section. Only Platform *shows* them, because
     only Platform's panels animate — the rest would be two inputs that change
     nothing. */
  return {
    key: "tabs",
    label: "Tabs",
    fnPrefix: "tab",
    parent: "section",
    fields,
    createArgs: ["tab_key", "label", "transition_duration_ms", "transition_easing", DISPLAY_ORDER],
    updateArgs: ["label", "transition_duration_ms", "transition_easing"],
    retired: ["transition_duration_ms", "transition_easing"],
  };
}

/* Not managed in the CMS for now: the website's frontend binds this data
   straight from the CMOTS API. To bring it back, uncomment this block and its
   two entries further down, make cms.section_in_cms() (migration 021) allow
   the key again, and run `node scripts/sync-registry.mjs`. */
// const IPOS: SectionDef = {
//   key: "ipos",
//   label: "IPOs",
//   hasBlock: true,
//   collections: [
//     tabsCollection(),
//     {
//       key: "items",
//       label: "IPOs",
//       fnPrefix: "ipo",
//       parent: "tab",
//       fields: [
//         { name: "name", label: "Company", kind: "text", required: true },
//         { name: "status", label: "Status", kind: "text" },
//         { name: "date_range", label: "Date range", kind: "text" },
//         { name: "price_band", label: "Price band", kind: "text" },
//         { name: "issue_size", label: "Issue size", kind: "text" },
//         { name: "min_investment", label: "Minimum investment", kind: "text" },
//         { name: "min_investment_unit", label: "Minimum investment unit", kind: "text" },
//         { name: "listing_note", label: "Listing note", kind: "text" },
//         { name: "listing_date", label: "Listing date", kind: "text" },
//         { name: "closing_note", label: "Closing note", kind: "text" },
//         { name: "closing_date", label: "Closing date", kind: "text" },
//         { name: "apply_label", label: "Apply button", kind: "text" },
//         { name: "know_more_label", label: "Know more button", kind: "text" },
//         { name: "apply_href", label: "Apply link", kind: "href" },
//         { name: "know_more_href", label: "Know more link", kind: "href" },
//       ],
//       createArgs: [
//         "name",
//         "status",
//         "date_range",
//         "price_band",
//         "issue_size",
//         "min_investment",
//         "min_investment_unit",
//         "listing_note",
//         "listing_date",
//         "closing_note",
//         "closing_date",
//         "apply_label",
//         "know_more_label",
//         "apply_href",
//         "know_more_href",
//         DISPLAY_ORDER,
//       ],
//       updateArgs: [
//         "name",
//         "status",
//         "date_range",
//         "price_band",
//         "issue_size",
//         "min_investment",
//         "min_investment_unit",
//         "listing_note",
//         "listing_date",
//         "closing_note",
//         "closing_date",
//         "apply_label",
//         "know_more_label",
//         "apply_href",
//         "know_more_href",
//       ],
//     },
//   ],
// };

const OFFERINGS: SectionDef = {
  key: "offerings",
  label: "Fund It, Protect It",
  hasBlock: true,
  collections: [
    tabsCollection(),
    {
      key: "cards",
      label: "Cards",
      fnPrefix: "offering",
      parent: "tab",
      fields: [
        { name: "slug", label: "Slug", kind: "slug", required: true },
        f.title,
        f.lede,
        f.ctaHref,
        f.ctaNewTab,
        { name: "art_media_id", label: "Artwork", kind: "media", image: "offering" },
      ],
      createArgs: [
        "slug",
        "title",
        "lede",
        "highlight_lead",
        "highlight",
        "cta_label",
        "cta_label_mobile",
        "cta_href",
        "mobile_order",
        "art_media_id",
        "art_mobile_media_id",
        DISPLAY_ORDER,
        "cta_new_tab",
      ],
      updateArgs: [
        "title",
        "lede",
        "highlight_lead",
        "highlight",
        "cta_label",
        "cta_label_mobile",
        "cta_href",
        "mobile_order",
        "art_media_id",
        "art_mobile_media_id",
        "cta_new_tab",
      ],
      retired: ["highlight_lead", "highlight", "cta_label", "cta_label_mobile", "mobile_order", "art_mobile_media_id"],
    },
  ],
};

const PURPOSE: SectionDef = {
  key: "purpose",
  label: "Invest with a purpose",
  hasBlock: true,
  collections: [
    {
      key: "cards",
      label: "Cards",
      fnPrefix: "purpose_card",
      parent: "section",
      fields: [
        { name: "slug", label: "Slug", kind: "slug", required: true },
        f.title,
        f.lede,
        f.ctaHref,
        f.ctaNewTab,
        { name: "art_media_id", label: "Artwork", kind: "media", image: "purpose" },
      ],
      retired: ["cta_label"],
      createArgs: [
        "slug",
        "title",
        "lede",
        "cta_label",
        "cta_href",
        "art_media_id",
        DISPLAY_ORDER,
        "cta_new_tab",
      ],
      updateArgs: ["title", "lede", "cta_label", "cta_href", "art_media_id", "cta_new_tab"],
    },
    {
      key: "points",
      label: "Card points",
      fnPrefix: "purpose_point",
      parent: "card",
      fields: [{ name: "text", label: "Point", kind: "text", required: true }],
      createArgs: ["text", DISPLAY_ORDER],
      updateArgs: ["text"],
    },
  ],
};

const PLATFORM: SectionDef = {
  key: "platform",
  label: "Next-gen platform",
  hasBlock: true,
  collections: [
    tabsCollection(),
    {
      key: "steps",
      label: "Steps",
      fnPrefix: "platform_step",
      parent: "tab",
      fields: [
        f.title,
        { name: "body", label: "Body", kind: "textarea" },
      ],
      createArgs: ["title", "body", DISPLAY_ORDER],
      updateArgs: ["title", "body"],
    },
    {
      key: "panels",
      label: "Panels",
      fnPrefix: "platform_panel",
      parent: "tab",
      fields: [
        { name: "media_id", label: "Panel image", kind: "media", image: "platform-panel" },
        {
          name: "step_index",
          label: "Step",
          kind: "number",
          help: "Which step shows this panel. Zero-based.",
        },
      ],
      createArgs: ["media_id", "step_index", DISPLAY_ORDER],
      updateArgs: ["media_id", "step_index"],
    },
  ],
};

const RESEARCH: SectionDef = {
  key: "research",
  label: "Analysis you can trust",
  hasBlock: true,
  collections: [
    tabsCollection(),
    {
      key: "reports",
      label: "Reports",
      fnPrefix: "research",
      parent: "tab",
      fields: [
        { ...f.title, label: "Report name" },
        f.href,
        { name: "cover_media_id", label: "Thumbnail", kind: "media", image: "research-cover" },
      ],
      createArgs: ["title", "kind", "published_on", "href", "cover_media_id", DISPLAY_ORDER],
      updateArgs: ["title", "kind", "published_on", "href", "cover_media_id"],
      retired: ["kind"],
    },
  ],
};

const NEWS: SectionDef = {
  key: "news",
  label: "Daily Market Digest",
  hasBlock: true,
  collections: [
    {
      key: "items",
      label: "Stories",
      fnPrefix: "news",
      parent: "section",
      onPage: {
        limit: 4,
        leadFirst: true,
        note: "Feature a story to put it on the home page, and drag to rank it. Rank 1 is the large card; ranks 2 to 4 are the small cards beside it.",
      },
      fields: [
        f.title,
        { name: "published_label", label: "Timestamp", kind: "text", help: "Printed as written." },
        f.href,
        { name: "image_media_id", label: "Image", kind: "media", image: "news" },
      ],
      /* is_lead is no longer chosen: the first featured story is the lead. The
         argument remains because news_create still takes it; the API fills it
         in. */
      createArgs: ["title", "published_label", "href", "is_lead", "image_media_id", DISPLAY_ORDER],
      updateArgs: ["title", "published_label", "href", "image_media_id"],
    },
  ],
};

const LEARN: SectionDef = {
  key: "learn",
  label: "Learn before you invest",
  hasBlock: true,
  collections: [
    tabsCollection(),
    {
      key: "lessons",
      label: "Lessons",
      fnPrefix: "lesson",
      parent: "tab",
      fields: [
        f.title,
        f.href,
        { name: "thumbnail_media_id", label: "Thumbnail", kind: "media", image: "lesson" },
      ],
      createArgs: ["title", "duration", "published_on", "href", "thumbnail_media_id", DISPLAY_ORDER],
      updateArgs: ["title", "duration", "published_on", "href", "thumbnail_media_id"],
      retired: ["duration", "published_on"],
    },
  ],
};

const TESTIMONIALS: SectionDef = {
  key: "testimonials",
  label: "Testimonials",
  hasBlock: true,
  collections: [
    {
      key: "items",
      label: "Testimonials",
      fnPrefix: "testimonial",
      parent: "section",
      /* No avatar: the card renders quote and author only. A control that
         changes nothing on the page is worse than no control. */
      fields: [
        { name: "quote", label: "Quote", kind: "textarea", required: true },
        { name: "author", label: "Author", kind: "text" },
      ],
      createArgs: ["quote", "author", DISPLAY_ORDER],
      updateArgs: ["quote", "author"],
    },
  ],
};

/* Not managed in the CMS for now: the plans come from the Brokerage Plans CMS (a later sprint). Restore with section_in_cms() and registry.json. */
// const PRICING: SectionDef = {
//   key: "pricing",
//   label: "Pricing",
//   hasBlock: true,
//   collections: [
//     {
//       key: "plans",
//       label: "Plans",
//       fnPrefix: "plan",
//       parent: "section",
//       fields: [
//         { name: "name", label: "Plan name", kind: "text", required: true },
//         { name: "price", label: "Price", kind: "text" },
//         { name: "price_note", label: "Price note", kind: "text" },
//         {
//           name: "accent",
//           label: "Accent",
//           kind: "select",
//           options: ["suvidha", "prozero", "women"],
//           required: true,
//         },
//         f.ctaLabel,
//         f.ctaHref,
//         { name: "icon_media_id", label: "Plan icon", kind: "media" },
//       ],
//       createArgs: [
//         "name",
//         "price",
//         "price_note",
//         "accent",
//         "cta_label",
//         "cta_href",
//         "icon_media_id",
//         DISPLAY_ORDER,
//       ],
//       updateArgs: ["name", "price", "price_note", "accent", "cta_label", "cta_href", "icon_media_id"],
//     },
//     {
//       key: "features",
//       label: "Plan features",
//       fnPrefix: "plan_feature",
//       parent: "plan",
//       fields: [{ name: "text", label: "Feature", kind: "text", required: true }],
//       createArgs: ["text", DISPLAY_ORDER],
//       updateArgs: ["text"],
//     },
//   ],
// };

const FAQ: SectionDef = {
  key: "faq",
  label: "FAQ",
  hasBlock: true,
  collections: [
    {
      key: "items",
      label: "Questions",
      fnPrefix: "faq",
      parent: "section",
      fields: [
        { name: "question", label: "Question", kind: "text", required: true },
        { name: "answer", label: "Answer", kind: "richtext" },
      ],
      createArgs: ["question", "answer", DISPLAY_ORDER],
      updateArgs: ["question", "answer"],
    },
  ],
};

const APP_PROMO: SectionDef = {
  key: "app-promo",
  label: "App Download Promo",
  hasBlock: true,
  collections: [
    {
      key: "banners",
      label: "Promotional banners",
      fnPrefix: "banner",
      parent: "section",
      fields: [
        f.title,
        { name: "description", label: "Body", kind: "textarea" },
        f.ctaHref,
        { name: "image_media_id", label: "Artwork", kind: "media", image: "app-banner" },
      ],
      retired: ["cta_label", "image_mobile_media_id", "starts_at", "ends_at"],
      createArgs: [
        "title",
        "description",
        "cta_label",
        "cta_href",
        "image_media_id",
        "image_mobile_media_id",
        "starts_at",
        "ends_at",
        DISPLAY_ORDER,
      ],
      updateArgs: [
        "title",
        "description",
        "cta_label",
        "cta_href",
        "image_media_id",
        "image_mobile_media_id",
        "starts_at",
        "ends_at",
      ],
    },
  ],
};

/* Not in the Sprint 1 BRD, so not managed in the CMS for now. */
// const STICKY_NUDGE: SectionDef = {
//   key: "sticky-nudge",
//   label: "Sticky Nudge",
//   hasBlock: false,
//   singleton: "sticky-nudge",
//   collections: [],
// };

/* --- the folds, in page order ---------------------------------------------- */

export const SECTIONS: Record<string, SectionDef> = Object.fromEntries(
  [
    HERO,
    // MARKET_PULSE, — bound from CMOTS on the frontend
    BENTO,
    // IPOS, — bound from CMOTS on the frontend
    OFFERINGS,
    PURPOSE,
    PLATFORM,
    RESEARCH,
    NEWS,
    LEARN,
    TESTIMONIALS,
    // PRICING, — Brokerage Plans CMS, a later sprint
    FAQ,
    APP_PROMO,
    // STICKY_NUDGE, — not in the Sprint 1 BRD
  ].map((s) => [s.key, s]),
);

export const SECTION_ORDER: readonly string[] = [
  "hero",
  // "market-pulse",
  "bento",
  // "ipos",
  "offerings",
  "purpose",
  "platform",
  "research",
  "news",
  "learn",
  "testimonials",
  // "pricing",
  "faq",
  "app-promo",
  // "sticky-nudge",
];

/* --- collections that belong to no fold ----------------------------------- */

/**
 * The footer's own content. Reached from the Footer screen rather than the
 * home hub, because the footer renders on every marketing route and is not a
 * `page_sections` row.
 */
export const FOOTER_COLLECTIONS: readonly CollectionDef[] = [
  {
    key: "legal",
    label: "Legal blocks",
    fnPrefix: "legal",
    parent: "none",
    fields: [
      { name: "content_key", label: "Key", kind: "slug", required: true },
      { name: "name", label: "Name", kind: "text", required: true },
      { name: "body", label: "Body", kind: "textarea" },
    ],
    createArgs: ["content_key", "name", "body", DISPLAY_ORDER],
    updateArgs: ["name", "body"],
  },
  {
    key: "stock-letters",
    label: "Stock index",
    fnPrefix: "stock_letter",
    parent: "none",
    fields: [
      { name: "letter", label: "Letter", kind: "text", required: true },
      { name: "href", label: "Link", kind: "href" },
    ],
    createArgs: ["letter", "href", DISPLAY_ORDER],
    updateArgs: ["letter", "href"],
  },
  {
    key: "stock-links",
    label: "Keyword chips",
    fnPrefix: "stock_link",
    parent: "none",
    fields: [
      { name: "label", label: "Label", kind: "text", required: true },
      { name: "href", label: "Link", kind: "href" },
    ],
    createArgs: ["label", "href", DISPLAY_ORDER],
    updateArgs: ["label", "href"],
  },
];


/* --- the shells ----------------------------------------------------------- */

/**
 * `section_blocks` — the shell every fold shares.
 *
 * `title_break_after` and `subtitle_break_after` are here because
 * `SectionHead` on the public site takes them: the mobile frames break
 * several headings at a chosen word rather than letting them wrap, and
 * dropping the controls would silently change those layouts.
 */
export const BLOCK_FIELDS: readonly FieldDef[] = [
  { name: "title", label: "Heading (H2)", kind: "text" },
];

/** `hero_sections` — the fold with its own table rather than a shared shell. */
export const HERO_FIELDS: readonly FieldDef[] = [
  { name: "title_lead", label: "Hero banner header (H1)", kind: "text", help: "The fixed words before the rotating sub-heading." },
  { name: "subtext_line_1", label: "Hero banner text, first line", kind: "text" },
  { name: "subtext_line_2", label: "Hero banner text, second line", kind: "text" },
  { name: "watermark_left", label: "Hero banner blur text, left", kind: "text" },
  { name: "watermark_right", label: "Hero banner blur text, right", kind: "text" },
  { name: "mockup_media_id", label: "Centre image / GIF", kind: "media", image: "home-hero" },
];

/** `sticky_nudge` — the bar that follows the reader down the page. */
export const STICKY_FIELDS: readonly FieldDef[] = [
  { name: "title", label: "Title", kind: "text" },
  { name: "mobile_placeholder", label: "Mobile number placeholder", kind: "text" },
  { name: "name_placeholder", label: "Name placeholder", kind: "text" },
  { name: "cta_label", label: "Button label", kind: "text" },
  { name: "cta_href", label: "Button link", kind: "href" },
];

/* --- lookups -------------------------------------------------------------- */

export function resolveSection(section: string): SectionDef | null {
  return Object.hasOwn(SECTIONS, section) ? SECTIONS[section] : null;
}

/**
 * The single gate between a URL and a stored-function name.
 *
 * `home` is accepted for the home folds and `footer` for the collections
 * that hang off no fold, so both travel the same route handlers.
 */
export function resolveCollection(section: string, collection: string): CollectionDef | null {
  if (section === "footer") {
    return FOOTER_COLLECTIONS.find((c) => c.key === collection) ?? null;
  }

  const def = resolveSection(section);
  if (!def) return null;

  return def.collections.find((c) => c.key === collection) ?? null;
}

/** Looks a field up by name so a handler can coerce the value it was sent. */
export function fieldOf(def: CollectionDef, name: string): FieldDef | null {
  return def.fields.find((field) => field.name === name) ?? null;
}
