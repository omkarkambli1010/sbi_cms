#!/usr/bin/env node
/**
 * Generates db/seeds/002_home_content.sql from the marketing site's own
 * constants.
 *
 *   node scripts/generate-seed.mjs
 *
 * Why generate rather than transcribe: the whole point of the seed is that the
 * public page renders identically before and after it is switched over to the
 * CMS. A hand-typed copy of 763 lines of copy would be wrong somewhere, and
 * the diff that catches it runs at the very end of the project. Reading the
 * constants directly makes the class of error impossible.
 *
 * sbi-home.ts is TypeScript and this is Node 21, which cannot import it. It is
 * transpiled with the TypeScript compiler already in devDependencies and the
 * plain JavaScript is imported from the OS temp directory — nothing is written
 * into either repository.
 *
 * Copy that lives in a component rather than in the constants file (section
 * headings, arrow labels, the footer's href rules) is duplicated below, each
 * occurrence marked with the file it was read from. Those are the only literal
 * strings in this script; everything else comes from the import.
 */

import { mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

import ts from "typescript";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const SITE = process.env.SBI_SITE_DIR ?? "D:\\tmp\\sbisecurities-web-main";
const CONSTANTS = path.join(SITE, "src", "constants", "sbi-home.ts");
const OUT = path.join(ROOT, "db", "seeds", "002_home_content.sql");

/* --- load the constants --------------------------------------------------- */

async function loadConstants() {
  let source;
  try {
    source = readFileSync(CONSTANTS, "utf8");
  } catch {
    console.error(
      [
        "",
        `Could not read ${CONSTANTS}.`,
        "",
        "This script reads the marketing site's copy directly. Point it at a",
        "checkout with SBI_SITE_DIR:",
        "",
        "  SBI_SITE_DIR=/path/to/sbisecurities-web node scripts/generate-seed.mjs",
        "",
      ].join("\n"),
    );
    process.exit(1);
  }

  const js = ts.transpileModule(source, {
    compilerOptions: { module: ts.ModuleKind.ESNext, target: ts.ScriptTarget.ES2022 },
  }).outputText;

  const dir = mkdtempSync(path.join(tmpdir(), "sbi-seed-"));
  const file = path.join(dir, "sbi-home.mjs");
  writeFileSync(file, js, "utf8");

  return import(pathToFileURL(file).href);
}

/* --- SQL literals --------------------------------------------------------- */

/** The only place a value becomes SQL text. Everything goes through it. */
function lit(value) {
  if (value === null || value === undefined) return "NULL";
  if (typeof value === "number") return String(value);
  if (typeof value === "boolean") return value ? "TRUE" : "FALSE";
  return `'${String(value).replace(/'/g, "''")}'`;
}

function textArray(values) {
  const sql = !values || values.length === 0 ? "'{}'" : `ARRAY[${values.map(lit).join(", ")}]`;
  return `coalesce((${sql})::TEXT[], '{}')`;
}

/** `(SELECT id FROM cms.media_assets WHERE url = '…')`, or NULL. */
function media(url) {
  if (!url) return "NULL";
  return `(SELECT id FROM cms.media_assets WHERE url = ${lit(url)})`;
}

function section(key) {
  return (
    "(SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id " +
    `WHERE p.slug = btrim('home') AND s.section_key = btrim(${lit(key)}))`
  );
}

/** A date the site prints as "28 July 2026" becomes a DATE the database sorts. */
function isoDate(printed) {
  const parsed = new Date(`${printed} UTC`);
  if (Number.isNaN(parsed.getTime())) return null;
  return parsed.toISOString().slice(0, 10);
}

function slugify(text) {
  return text
    .toLowerCase()
    .replace(/&/g, "and")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

/* --- copy that lives in components, not in sbi-home.ts -------------------- */

/** FooterLinkGroup.tsx — reproduced so seeded hrefs equal rendered hrefs. */
const FOOTER_ROUTES = {
  "About us": "/about",
  "54EC Bonds": "/cgs-bond",
  "SBI Realty": "/sso-realty",
  Blogs: "/blogs",
  "Open Demat Account": "/open-account",
  "MF Returns Calculator": "/calculators",
  "SIP Calculator": "/calculators",
  "Lumpsum Calculator": "/calculators",
  "Step-up SIP Calculator": "/calculators",
  "SWP Calculator": "/calculators",
  "FD Calculator": "/calculators",
  "NPS Calculator": "/calculators",
  "Home Loan EMI Calculator": "/calculators",
  "Car Loan EMI Calculator": "/calculators",
  "CAGR Calculator": "/calculators",
  "Loan EMI Calculator": "/calculators",
  "RD Calculator": "/calculators",
  "Retirement Calculator": "/calculators",
};

function footerHref(label, group) {
  if (FOOTER_ROUTES[label]) return FOOTER_ROUTES[label];
  const slug = slugify(label);
  if (group === "LOANS") return `/loans/${slug}`;
  if (group === "INSURANCES") return `/insurance/${slug}`;
  if (group === "MARKETS") return `/markets/${slug}`;
  return `/${slug}`;
}

/**
 * The shell of each fold, as the components set it today.
 *
 * `arrowHref` is null for Learn because the component derives it from the
 * selected tab (`#learn-${tabSlug}` in LearnSection.tsx). Storing a fixed
 * value would change what the page renders, which is exactly what this seed
 * must not do; the derived link stays in the component.
 */
const BLOCKS = (C) => [
  {
    key: "market-pulse",
    title: "Market Pulse", // MarketPulse.tsx
    arrowHref: "#markets",
    arrowLabel: "All markets",
  },
  {
    key: "bento",
    title: C.BENTO.title,
    subtitle: C.BENTO.subtext,
    subtitleMobile: C.BENTO.subtextMobile,
  },
  {
    key: "ipos",
    title: "IPOs", // IposSection.tsx
    arrowHref: "#ipos",
    arrowLabel: "All IPOs",
  },
  {
    key: "offerings",
    title: "Fund It, Protect It", // OfferingsSection.tsx
    subtitle: "Financial solutions for more than just investing",
    subtitleBreakAfter: 5,
    arrowHref: "#offerings",
    arrowLabel: "All loans and insurance",
  },
  {
    key: "purpose",
    title: C.PURPOSE.title,
    subtitle: C.PURPOSE.subtext,
    titleBreakAfter: 2,
    subtitleBreakAfter: 7,
    arrowHref: "#goals",
    arrowLabel: "All investment goals",
  },
  {
    key: "platform",
    title: C.PLATFORM.title,
    subtitle: C.PLATFORM.subtext,
    titleBreakAfter: 1, // PlatformSection.tsx breaks after the first word
    subtitleBreakAfter: 7,
  },
  {
    key: "research",
    title: "Analysis you can trust", // ResearchSection.tsx
    titleBreakAfter: 2,
    arrowHref: "#research-reports",
    arrowLabel: "All research reports",
  },
  {
    key: "news",
    title: C.NEWS.title,
    subtitle: C.NEWS.subtext,
    titleBreakAfter: 2,
    arrowHref: "#news",
    arrowLabel: "All market news",
  },
  {
    key: "learn",
    title: "Learn before you invest", // LearnSection.tsx
    titleBreakAfter: 2,
    arrowHref: null,
    arrowLabel: "",
  },
  { key: "testimonials", title: "Testimonials" }, // TestimonialsSection.tsx
  {
    key: "pricing",
    title: "Pricing Plans", // PricingSection.tsx
    arrowHref: "#pricing",
    arrowLabel: "All pricing plans",
  },
  {
    key: "faq",
    title: "Frequently Asked Questions", // FaqSection.tsx
    titleBreakAfter: 2,
    ctaLabel: "View All FAQs",
    ctaHref: "#faqs",
  },
  { key: "app-promo", title: C.FOOTER_CTA.title, titleBreakAfter: 2 },
  { key: "sticky-nudge", title: C.STICKY_NUDGE.title },
];

/**
 * Media the CMS owns.
 *
 * Decorative glyphs — carets, ticks, checks, plus/minus, chevrons, the search
 * and menu icons — are not here. They are part of the component design rather
 * than content (design §9), and registering them would put controls in the
 * dashboard that change nothing an editor would recognise.
 */
const MEDIA = [
  ["/figma/header/logo-mark.svg", "svg", "SBI Securities registered mark", "brand"],
  ["/figma/footer/logo-b.svg", "svg", "SBI Securities", "brand"],
  ["/figma/footer/phone.png", "png", "", "app-promo"],
  ["/figma/market-pulse/bull-bear.svg", "svg", "", "market-pulse"],
  ["/figma/bento/margin-scale.png", "png", "", "bento"],
  ["/figma/bento/nri-globe.png", "png", "", "bento"],
  ["/figma/bento/nri-phone.png", "png", "", "bento"],
  ["/figma/bento/support-india.png", "png", "", "bento"],
  ["/figma/bento/baskets-chart.png", "png", "", "bento"],
  ["/figma/bento/baskets-phone.png", "png", "", "bento"],
  ["/figma/offerings/home-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/education-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/car-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/mobile/home-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/mobile/education-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/mobile/car-loan.svg", "svg", "", "offerings"],
  ["/figma/offerings/life-insurance.svg", "svg", "", "offerings"],
  ["/figma/offerings/health-insurance.svg", "svg", "", "offerings"],
  ["/figma/offerings/term-insurance.svg", "svg", "", "offerings"],
  ["/figma/purpose/retirement.png", "png", "", "purpose"],
  ["/figma/purpose/wealth.png", "png", "", "purpose"],
  ["/figma/purpose/education.png", "png", "", "purpose"],
  ["/figma/purpose/home.png", "png", "", "purpose"],
  ["/figma/platform/app-panel.png", "png", "", "platform"],
  ["/figma/platform/terminal-panel.png", "png", "", "platform"],
  ["/figma/research/report-1.png", "png", "", "research"],
  ["/figma/research/report-2.png", "png", "", "research"],
  ["/figma/research/report-3.png", "png", "", "research"],
  ["/figma/research/report-4.png", "png", "", "research"],
  ["/figma/news/lead.png", "png", "", "news"],
  ["/figma/news/item-1.png", "png", "", "news"],
  ["/figma/news/item-2.png", "png", "", "news"],
  ["/figma/news/item-3.png", "png", "", "news"],
  ["/figma/learn/lesson-1.png", "png", "", "learn"],
  ["/figma/learn/lesson-2.png", "png", "", "learn"],
  ["/figma/learn/lesson-3.png", "png", "", "learn"],
  ["/figma/learn/lesson-4.png", "png", "", "learn"],
  ["/figma/pricing/suvidha.png", "png", "", "pricing"],
  ["/figma/pricing/prozero.png", "png", "", "pricing"],
  ["/figma/pricing/women.png", "png", "", "pricing"],
  ["/figma/sticky/thea.png", "png", "", "sticky-nudge"],
];

const MIME = { svg: "image/svg+xml", png: "image/png", jpg: "image/jpeg", webp: "image/webp" };

/* --- statements ----------------------------------------------------------- */

/*
 * The seed is plain SQL: it has to run on a database with no stored routines.
 * Each function below is one INSERT/UPDATE shape, and is the only place that
 * shape is written down.
 */

/** A text argument. A quoted value with a quote inside it is cast explicitly. */
function text(value) {
  if (value === null || value === undefined) return "(NULL)::TEXT";
  const sql = lit(value);
  return String(value).includes("'") ? `(${sql})::TEXT` : sql;
}

/** Required columns are trimmed; optional ones fall back to empty. */
const req = (value) => `btrim(${text(value)})`;
const opt = (value) => `coalesce(${text(value)}, '')`;

/** Columns where an empty string means "not set". */
const blankToNull = (value) => `nullif(btrim(coalesce(${text(value)}, '')), '')`;

const id = (subquery) => (subquery === "NULL" ? "(NULL)::BIGINT" : `(${subquery})::BIGINT`);

/** `display_order`: the given position, else one past the current last row. */
const nextOrder = (order, table, where) =>
  `coalesce(${order},
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.${table} WHERE ${where}))`;

/** The same, for statements indented one level further. */
const nextOrderDeep = (order, table, where) =>
  `coalesce(${order},
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.${table} WHERE ${where}))`;

function mediaCreate(url, file, mime, alt, folder) {
  return `INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    ${req(url)}, ${req(file)}, ${req(mime)}, ${opt(alt)},
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(${req(folder)}, ''), 'general'),
    (NULL)::BIGINT
  )
${"  "}
${"  "}
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;`;
}

function siteSettingsUpdate(brand, searchPlaceholder, logo, footerLogo) {
  return `INSERT INTO cms.site_settings (
    id, brand_name, legal_name, address, phone, email, search_placeholder,
    logo_media_id, footer_logo_media_id, connect_label, stocks_heading
  )
  VALUES (
    TRUE, ${req(brand.name)}, ${req(brand.legalName)}, ${opt(brand.address)},
    ${opt(brand.phone)}, ${opt(brand.email)}, ${opt(searchPlaceholder)},
    ${id(logo)}, ${id(footerLogo)},
    ${opt(null)}, ${opt(null)}
  )
  ON CONFLICT (id) DO UPDATE
     SET brand_name           = EXCLUDED.brand_name,
         legal_name           = EXCLUDED.legal_name,
         address              = EXCLUDED.address,
         phone                = EXCLUDED.phone,
         email                = EXCLUDED.email,
         search_placeholder   = EXCLUDED.search_placeholder,
         logo_media_id        = EXCLUDED.logo_media_id,
         footer_logo_media_id = EXCLUDED.footer_logo_media_id,
         connect_label        = EXCLUDED.connect_label,
         stocks_heading       = EXCLUDED.stocks_heading;`;
}

/** `parent` is "NULL" for a column heading, else the variable holding its id. */
function navItemCreate(menuKey, label, href, parent) {
  const menu = `(SELECT id FROM cms.navigation_menus WHERE menu_key = ${req(menuKey)})`;
  return `INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES (${menu}, ${id(parent)}, ${req(label)}, coalesce(nullif(${req(href)}, ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = ${menu} AND parent_id IS NOT DISTINCT FROM ${id(parent)}))`;
}

function sectionBlockUpdate(b) {
  const columns = [
    "eyebrow", "title", "title_lines", "subtitle", "subtitle_mobile", "description",
    "title_break_after", "subtitle_break_after", "align", "tone",
    "cta_label", "cta_label_mobile", "cta_href", "cta_visible",
    "secondary_cta_label", "secondary_cta_href", "secondary_cta_visible",
    "arrow_href", "arrow_label",
    "image_media_id", "image_mobile_media_id",
    "background_media_id", "background_mobile_media_id", "background_color",
  ];
  return `INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT ${section(b.key)}), ${opt("")}, ${opt(b.title ?? "")},
    coalesce(('{}')::TEXT[], '{}'), ${opt(b.subtitle ?? "")},
    ${opt(b.subtitleMobile ?? "")}, ${opt("")},
    ${b.titleBreakAfter ?? "(NULL)::INTEGER"}, ${b.subtitleBreakAfter ?? "(NULL)::INTEGER"},
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    ${opt(b.ctaLabel ?? "")}, ${opt("")},
    ${blankToNull(b.ctaHref || null)}, coalesce(TRUE, TRUE),
    ${opt("")},
    ${blankToNull(null)},
    coalesce(FALSE, FALSE),
    ${blankToNull(b.arrowHref || null)}, ${opt(b.arrowLabel ?? "")},
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
${columns.map((c) => `    ${c.padEnd(26)} = EXCLUDED.${c}`).join(",\n")};`;
}

function tickerCreate(sectionKey, t, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.ticker_items (section_id, name, price, change, direction, display_order)
  VALUES (
    ${sec}, ${req(t.name)}, ${opt(t.price)}, ${opt(t.change)},
    coalesce(nullif(${req(t.direction)}, ''), 'up'),
    ${nextOrder(order, "ticker_items", `section_id = ${sec}`)}
  );`;
}

function bentoCardCreate(sectionKey, key, lines, lev, art, art2, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.bento_cards (
    section_id, card_key, title_lines, href,
    leverage_upto, leverage_value, leverage_label,
    art_media_id, art_secondary_media_id, display_order
  )
  VALUES (
    ${sec}, ${req(key)}, ${textArray(lines)},
    ${blankToNull(null)},
    ${blankToNull(lev?.upto ?? null)},
    ${blankToNull(lev?.value ?? null)},
    ${blankToNull(lev?.label ?? null)},
    ${id(art)}, ${id(art2)},
    ${nextOrder(order, "bento_cards", `section_id = ${sec}`)}
  );`;
}

function statCreate(sectionKey, stat, ownerKey, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.stat_items (
    section_id, owner_key, value, label, label_lines, description, icon_media_id, display_order
  )
  VALUES (
    ${sec}, coalesce(nullif(${req(ownerKey)}, ''), 'default'),
    ${req(stat.value)}, ${opt(stat.label.join(" "))}, ${textArray(stat.label)},
    ${opt("")}, (NULL)::BIGINT,
    ${nextOrder(order, "stat_items", `section_id = ${sec}`)}
  );`;
}

function tabCreate(sectionKey, label, durationMs, easing, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ${sec}, ${req(slugify(label))}, ${req(label)},
    ${durationMs ?? "(NULL)::INTEGER"}, ${blankToNull(easing)},
    ${""}
    ${""}
    ${nextOrder(order, "section_tabs", `section_id = ${sec}`)}
  ) RETURNING id INTO v_tab;`;
}

function ipoCreate(ipo, order) {
  return `INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, ${req(ipo.name)}, ${opt(ipo.status)}, ${opt(ipo.dateRange)},
    ${opt(ipo.priceBand)}, ${opt(ipo.issueSize)},
    ${opt(ipo.minInvestment)}, ${opt(ipo.minInvestmentUnit)},
    ${opt(ipo.listingNote)}, ${opt(ipo.listingDate)},
    ${opt(ipo.closingNote)}, ${opt(ipo.closingDate)},
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    ${blankToNull(null)},
    ${blankToNull(null)},
    ${nextOrder(order, "ipo_items", "tab_id = (v_tab)::BIGINT")}
  );`;
}

function offeringCreate(card, order) {
  return `INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, ${req(card.slug)}, ${req(card.title)}, ${opt(card.lede)},
    ${opt(card.highlightLead ?? "")}, ${opt(card.highlight)},
    ${opt(card.cta)}, ${opt(card.ctaMobile)},
    ${blankToNull(null)}, coalesce(${card.mobileOrder}, 0),
    ${id(media(card.art))}, ${id(media(card.artMobile ?? null))},
    ${nextOrder(order, "offering_cards", "tab_id = (v_tab)::BIGINT")},
    coalesce(FALSE, FALSE)
  );`;
}

function purposeCardCreate(sectionKey, card, art, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    ${sec}, ${req(card.slug)}, ${req(card.title)}, ${opt(card.lede)},
    ${opt(card.cta)}, ${blankToNull(null)}, ${id(art)},
    ${nextOrder(order, "purpose_cards", `section_id = ${sec}`)},
    coalesce(FALSE, FALSE)
  ) RETURNING id INTO v_card;`;
}

/** Card points and plan features: a line of text under a parent row. */
function lineCreate(table, parentColumn, parent, value, order) {
  return `INSERT INTO cms.${table} (${parentColumn}, text, display_order)
  VALUES ((${parent})::BIGINT, ${req(value)},
          ${nextOrderDeep(order, table, `${parentColumn} = (${parent})::BIGINT`)});`;
}

function platformStepCreate(step, order) {
  return `INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, ${req(step.title)}, ${opt(step.body)},
          ${nextOrderDeep(order, "platform_steps", "tab_id = (v_tab)::BIGINT")});`;
}

function platformPanelCreate(art, stepIndex, order) {
  return `INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ${id(art)}, coalesce(${stepIndex}, 0),
          coalesce(${order}, coalesce(${stepIndex}, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;`;
}

function researchCreate(report, cover, order) {
  return `INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, ${req(report.title)}, ${opt(report.kind)},
          coalesce((${text(isoDate(report.date))})::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          ${blankToNull(null)}, ${id(cover)},
          ${nextOrderDeep(order, "research_reports", "tab_id = (v_tab)::BIGINT")});`;
}

/** Only one item may lead, so any current lead is cleared first. */
function newsCreate(sectionKey, item, isLead, image, order) {
  const sec = id(section(sectionKey));
  const flag = lit(isLead);
  return `UPDATE cms.news_items SET is_lead = FALSE WHERE section_id = ${sec} AND is_lead AND coalesce(${flag}, FALSE);
INSERT INTO cms.news_items (section_id, title, published_label, href, is_lead, image_media_id, display_order)
VALUES (${sec}, ${req(item.title)}, ${opt(item.timestamp)}, ${blankToNull(null)}, coalesce(${flag}, FALSE), ${id(image)},
        coalesce(${order}, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.news_items WHERE section_id = ${sec})));`;
}

function lessonCreate(lesson, thumbnail, order) {
  return `INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, ${req(lesson.title)}, ${opt(lesson.duration)}, (${text(isoDate(lesson.date))})::DATE,
          ${blankToNull(null)}, ${id(thumbnail)},
          ${nextOrderDeep(order, "lessons", "tab_id = (v_tab)::BIGINT")});`;
}

function testimonialCreate(sectionKey, t, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.testimonials (section_id, quote, author, display_order)
  VALUES (${sec}, ${req(t.quote)}, ${opt(t.author)},
          ${nextOrderDeep(order, "testimonials", `section_id = ${sec}`)});`;
}

function planCreate(sectionKey, plan, icon, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.pricing_plans (section_id, name, price, price_note, accent, cta_label, cta_href, icon_media_id, display_order)
  VALUES (${sec}, ${req(plan.name)}, ${opt(plan.price)}, ${opt(plan.priceNote ?? "")},
          coalesce(nullif(${req(plan.accent)}, ''), 'suvidha'), ${opt("")},
          ${blankToNull(null)}, ${id(icon)},
          ${nextOrderDeep(order, "pricing_plans", `section_id = ${sec}`)}) RETURNING id INTO v_plan;`;
}

function faqCreate(sectionKey, faq, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.faq_items (section_id, question, answer, display_order)
  VALUES (${sec}, ${req(faq.question)}, ${opt(faq.answer)},
          ${nextOrderDeep(order, "faq_items", `section_id = ${sec}`)});`;
}

function bannerCreate(sectionKey, promo, href, image, order) {
  const sec = id(section(sectionKey));
  return `INSERT INTO cms.promo_banners (
    section_id, title, description, cta_label, cta_href,
    image_media_id, image_mobile_media_id, starts_at, ends_at, display_order
  )
  VALUES (${sec}, ${req(promo.title)}, ${opt(promo.body)},
          ${opt(promo.cta)}, ${blankToNull(href)},
          ${id(image)}, (NULL)::BIGINT, (NULL)::TIMESTAMPTZ, (NULL)::TIMESTAMPTZ,
          ${nextOrderDeep(order, "promo_banners", `section_id = ${sec}`)});`;
}

function stickyNudgeUpdate(sectionKey, nudge) {
  return `INSERT INTO cms.sticky_nudge (section_id, title, mobile_placeholder, name_placeholder, cta_label, cta_href)
  VALUES ((SELECT ${section(sectionKey)}), ${opt(nudge.title)}, ${opt(nudge.mobilePlaceholder)},
          ${opt(nudge.namePlaceholder)}, ${opt(nudge.cta)},
          ${blankToNull(null)})
  ON CONFLICT (section_id) DO UPDATE SET
    title              = EXCLUDED.title,
    mobile_placeholder = EXCLUDED.mobile_placeholder,
    name_placeholder   = EXCLUDED.name_placeholder,
    cta_label          = EXCLUDED.cta_label,
    cta_href           = EXCLUDED.cta_href;`;
}

/** `display_order` for the footer lists, which have no parent row. */
const nextFooterOrder = (order, table) =>
  `coalesce(${order}, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.${table}))`;

function legalCreate(key, name, body, order) {
  return `INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (${req(key)}, ${req(name)}, ${opt(body)},
          ${nextFooterOrder(order, "legal_content")})
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;`;
}

function stockLetterCreate(letter, href, order) {
  return `INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (${req(letter)}, ${opt(href)},
          ${nextFooterOrder(order, "stock_index_letters")})
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;`;
}

function stockLinkCreate(label, href, order) {
  return `INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (${req(label)}, ${opt(href)},
          ${nextFooterOrder(order, "stock_links")});`;
}

/* --- emit ----------------------------------------------------------------- */

function build(C) {
  const out = [];
  const w = (line = "") => out.push(line);
  const heading = (text) => {
    w();
    w(`-- ${"-".repeat(74)}`);
    w(`-- ${text}`);
    w(`-- ${"-".repeat(74)}`);
  };

  w("-- ============================================================================");
  w("-- 002_home_content.sql — GENERATED. Do not edit by hand.");
  w("--");
  w("--   node scripts/generate-seed.mjs");
  w("--");
  w("-- Every string below is read from the marketing site's own source:");
  w("--   src/constants/sbi-home.ts, plus the section headings and href rules");
  w("-- that live in the components. Regenerating after a copy change keeps the");
  w("-- two in step; editing this file by hand does not.");
  w("--");
  w("-- Re-runnable. Content a fold owns is replaced wholesale rather than merged,");
  w("-- so running this again is \"put the shipped copy back\" — which is what the");
  w("-- seed is for. Media rows are upserted by URL instead, because an editor's");
  w("-- uploads live in the same table and must survive.");
  w("-- ============================================================================");
  w();
  w("SET search_path = cms, public;");
  w();
  w("BEGIN;");

  /* media ------------------------------------------------------------------ */
  heading("media — artwork the dashboard can swap; glyphs stay in the components");
  for (const [url, ext, alt, folder] of MEDIA) {
    w(mediaCreate(url, url.split("/").pop(), MIME[ext], alt, folder));
  }

  /* site settings ---------------------------------------------------------- */
  heading("site settings — BRAND, SEARCH_PLACEHOLDER");
  w(
    siteSettingsUpdate(
      C.BRAND,
      C.SEARCH_PLACEHOLDER,
      media("/figma/header/logo-main.svg"),
      media("/figma/footer/logo-a.svg"),
    ),
  );

  /* footer navigation ------------------------------------------------------ */
  heading("footer navigation — FOOTER_PRIMARY, FOOTER_SECONDARY, Help & Support");
  w("-- One menu per rendered column, so the five-column band survives a reorder");
  w("-- in the dashboard. Group headings are the top-level items; their links are");
  w("-- children, which is the nesting navigation_items already supports.");
  w();
  w("INSERT INTO cms.navigation_menus (menu_key, name, location) VALUES");
  const menus = [
    ["footer-primary", "Footer — primary columns"],
    ...C.FOOTER_SECONDARY.map((_, i) => [`footer-col-${i + 1}`, `Footer — column ${i + 1}`]),
    ["footer-utility", "Footer — utility"],
  ];
  w(menus.map(([key, name]) => `  (${lit(key)}, ${lit(name)}, 'footer')`).join(",\n"));
  w("ON CONFLICT (menu_key) DO UPDATE SET name = EXCLUDED.name, location = EXCLUDED.location;");
  w();
  w("DELETE FROM cms.navigation_items");
  w(" WHERE menu_id IN (SELECT id FROM cms.navigation_menus");
  w(`                    WHERE menu_key IN (${menus.map(([k]) => lit(k)).join(", ")}));`);
  w();
  w("DO $seed$");
  w("DECLARE");
  w("  v_group BIGINT;");
  w("BEGIN");

  const emitGroup = (menuKey, group) => {
    w(`  ${navItemCreate(menuKey, group.title, "#", "NULL")} RETURNING id INTO v_group;`);
    for (const label of group.links) {
      w(`  ${navItemCreate(menuKey, label, footerHref(label, group.title), "v_group")};`);
    }
  };

  for (const group of C.FOOTER_PRIMARY) emitGroup("footer-primary", group);
  C.FOOTER_SECONDARY.forEach((column, i) => {
    for (const group of column) emitGroup(`footer-col-${i + 1}`, group);
  });
  w(`  ${navItemCreate("footer-utility", "Help & Support", "/support", "NULL")};`);
  w("END");
  w("$seed$;");

  /* section blocks --------------------------------------------------------- */
  heading("section shells — the title / subtitle / CTA every fold shares");
  for (const b of BLOCKS(C)) {
    w();
    w(sectionBlockUpdate(b));
  }

  /* market pulse ----------------------------------------------------------- */
  heading("market pulse — MARKET_PULSE");
  w(`DELETE FROM cms.ticker_items WHERE section_id = ${section("market-pulse")};`);
  C.MARKET_PULSE.forEach((t, i) => w(tickerCreate("market-pulse", t, i + 1)));

  /* bento ------------------------------------------------------------------ */
  heading("explore our world — BENTO");
  w("-- BENTO.marginTrading.deposit and .buyingPower are not stored: that copy is");
  w("-- baked into margin-scale.png and nothing renders the constants (design §9).");
  w(`DELETE FROM cms.bento_cards WHERE section_id = ${section("bento")};`);
  w(`DELETE FROM cms.stat_items  WHERE section_id = ${section("bento")};`);
  const bentoCards = [
    ["margin-trading", C.BENTO.marginTrading.title, "/figma/bento/margin-scale.png", null, {
      upto: C.BENTO.marginTrading.upto,
      value: C.BENTO.marginTrading.multiple,
      label: C.BENTO.marginTrading.leverage,
    }],
    ["nri", C.BENTO.nri.title, "/figma/bento/nri-globe.png", "/figma/bento/nri-phone.png", null],
    ["support", C.BENTO.support.title, "/figma/bento/support-india.png", null, null],
    ["baskets", C.BENTO.baskets.title, "/figma/bento/baskets-chart.png",
      "/figma/bento/baskets-phone.png", null],
  ];
  bentoCards.forEach(([key, lines, art, art2, lev], i) => {
    w(bentoCardCreate("bento", key, lines, lev, media(art), media(art2), i + 1));
  });
  C.BENTO.support.stats.forEach((s, i) => w(statCreate("bento", s, "support", i + 1)));

  /* IPOs ------------------------------------------------------------------- */
  heading("IPOs — IPO_TABS, IPOS");
  w("-- Deleting the tabs cascades to their items, so a rerun cannot leave last");
  w("-- run's rows orphaned under a renamed tab.");
  w(`DELETE FROM cms.section_tabs WHERE section_id = ${section("ipos")};`);
  w("DO $seed$");
  w("DECLARE v_tab BIGINT;");
  w("BEGIN");
  C.IPO_TABS.forEach((label, ti) => {
    w(`  ${tabCreate("ipos", label, null, null, ti + 1)}`);
    /* The site shows the same six cards under every tab today. */
    C.IPOS.forEach((ipo, i) => w(`  ${ipoCreate(ipo, i + 1)}`));
  });
  w("END");
  w("$seed$;");

  /* offerings -------------------------------------------------------------- */
  heading("fund it, protect it — OFFERINGS_TABS, LOANS, INSURANCE");
  w(`DELETE FROM cms.section_tabs WHERE section_id = ${section("offerings")};`);
  w("DO $seed$");
  w("DECLARE v_tab BIGINT;");
  w("BEGIN");
  [
    [C.OFFERINGS_TABS[0], C.LOANS],
    [C.OFFERINGS_TABS[1], C.INSURANCE],
  ].forEach(([label, cards], ti) => {
    w(`  ${tabCreate("offerings", label, null, null, ti + 1)}`);
    cards.forEach((c, i) => w(`  ${offeringCreate(c, i + 1)}`));
  });
  w("END");
  w("$seed$;");

  /* purpose ---------------------------------------------------------------- */
  heading("invest with a purpose — PURPOSE");
  w("-- Artwork is derived from the slug today (`/figma/purpose/${slug}.png`).");
  w("-- Each card gets an explicit reference instead, so an editor can swap one");
  w("-- image without renaming a file. The files pointed at are the same ones.");
  w(`DELETE FROM cms.purpose_cards WHERE section_id = ${section("purpose")};`);
  w("DO $seed$");
  w("DECLARE v_card BIGINT;");
  w("BEGIN");
  C.PURPOSE.cards.forEach((card, i) => {
    const art = media(`/figma/purpose/${card.slug}.png`);
    w(`  ${purposeCardCreate("purpose", card, art, i + 1)}`);
    card.points.forEach((point, pi) => {
      w(`  ${lineCreate("purpose_card_points", "card_id", "v_card", point, pi + 1)}`);
    });
  });
  w("END");
  w("$seed$;");

  /* platform --------------------------------------------------------------- */
  heading("next-gen platform — PLATFORM, PLATFORM_TABS, PLATFORM_PANEL_TRANSITION");
  w("-- The per-tab Smart Animate timing is stored on the tab, because it differs");
  w("-- between the two and is read off the Figma reactions, not chosen here.");
  w(`DELETE FROM cms.section_tabs WHERE section_id = ${section("platform")};`);
  w("DO $seed$");
  w("DECLARE v_tab BIGINT;");
  w("BEGIN");
  C.PLATFORM_TABS.forEach((label, ti) => {
    const t = C.PLATFORM_PANEL_TRANSITION[label];
    w(`  ${tabCreate("platform", label, t?.durationMs, t?.easing ?? null, ti + 1)}`);
    (C.PLATFORM.steps[label] ?? []).forEach((step, i) => {
      w(`  ${platformStepCreate(step, i + 1)}`);
    });
    (C.PLATFORM.panels[label] ?? []).forEach((url, i) => {
      w(`  ${platformPanelCreate(media(url), i, i + 1)}`);
    });
  });
  w("END");
  w("$seed$;");

  /* research --------------------------------------------------------------- */
  heading("analysis you can trust — RESEARCH_TABS, RESEARCH");
  w("-- Cover art is picked by index today (`report-${i + 1}.png`); stored per row");
  w("-- here for the same reason as the purpose cards.");
  w(`DELETE FROM cms.section_tabs WHERE section_id = ${section("research")};`);
  w("DO $seed$");
  w("DECLARE v_tab BIGINT;");
  w("BEGIN");
  C.RESEARCH_TABS.forEach((label, ti) => {
    w(`  ${tabCreate("research", label, null, null, ti + 1)}`);
    C.RESEARCH.forEach((r, i) => {
      w(`  ${researchCreate(r, media(`/figma/research/report-${i + 1}.png`), i + 1)}`);
    });
  });
  w("END");
  w("$seed$;");

  /* news ------------------------------------------------------------------- */
  heading("your daily market digest — NEWS");
  w(`DELETE FROM cms.news_items WHERE section_id = ${section("news")};`);
  w(newsCreate("news", C.NEWS.lead, true, media("/figma/news/lead.png"), 1));
  C.NEWS.items.forEach((item, i) => {
    w(newsCreate("news", item, false, media(`/figma/news/item-${i + 1}.png`), i + 2));
  });

  /* learn ------------------------------------------------------------------ */
  heading("learn before you invest — LEARN_TABS, LESSONS");
  w("-- Thumbnails cycle through four files today (`lesson-${(i % 4) + 1}.png`).");
  w(`DELETE FROM cms.section_tabs WHERE section_id = ${section("learn")};`);
  w("DO $seed$");
  w("DECLARE v_tab BIGINT;");
  w("BEGIN");
  C.LEARN_TABS.forEach((label, ti) => {
    w(`  ${tabCreate("learn", label, null, null, ti + 1)}`);
    C.LESSONS.forEach((lesson, i) => {
      w(`  ${lessonCreate(lesson, media(`/figma/learn/lesson-${(i % 4) + 1}.png`), i + 1)}`);
    });
  });
  w("END");
  w("$seed$;");

  /* testimonials ----------------------------------------------------------- */
  heading("testimonials — TESTIMONIALS");
  w("-- No avatar column: the card renders quote and author only (design §9).");
  w(`DELETE FROM cms.testimonials WHERE section_id = ${section("testimonials")};`);
  C.TESTIMONIALS.forEach((t, i) => w(testimonialCreate("testimonials", t, i + 1)));

  /* pricing ---------------------------------------------------------------- */
  heading("pricing — PLANS");
  w(`DELETE FROM cms.pricing_plans WHERE section_id = ${section("pricing")};`);
  w("DO $seed$");
  w("DECLARE v_plan BIGINT;");
  w("BEGIN");
  C.PLANS.forEach((plan, i) => {
    w(`  ${planCreate("pricing", plan, media(`/figma/pricing/${plan.accent}.png`), i + 1)}`);
    plan.features.forEach((feature, fi) => {
      w(`  ${lineCreate("pricing_plan_features", "plan_id", "v_plan", feature, fi + 1)}`);
    });
  });
  w("END");
  w("$seed$;");

  /* FAQ -------------------------------------------------------------------- */
  heading("FAQ — FAQS");
  w(`DELETE FROM cms.faq_items WHERE section_id = ${section("faq")};`);
  C.FAQS.forEach((faq, i) => w(faqCreate("faq", faq, i + 1)));

  /* app promo -------------------------------------------------------------- */
  heading("app download promo — FOOTER_CTA");
  w("-- The banner IS the card's content, and both window bounds are null, so the");
  w("-- fold renders exactly what it renders today while scheduling a replacement");
  w("-- becomes possible without a code change (design §8.3).");
  w(`DELETE FROM cms.promo_banners WHERE section_id = ${section("app-promo")};`);
  w(bannerCreate("app-promo", C.FOOTER_CTA, "/download-app", media("/figma/footer/phone.png"), 1));

  /* sticky nudge ----------------------------------------------------------- */
  heading("sticky nudge — STICKY_NUDGE");
  w(stickyNudgeUpdate("sticky-nudge", C.STICKY_NUDGE));

  /* footer content --------------------------------------------------------- */
  heading("footer legal, stock index, keyword chips — FOOTER_LEGAL, STOCK_*");
  w("DELETE FROM cms.legal_content;");
  const legal = [
    ["registration-1", "Registration line 1", C.FOOTER_LEGAL.registration[0]],
    ["registration-2", "Registration line 2", C.FOOTER_LEGAL.registration[1]],
    ["trading", "Trading disclosure", C.FOOTER_LEGAL.trading],
    ["authorization", "IRDAI authorisation", C.FOOTER_LEGAL.authorization],
    ["warning", "Fraud warning", C.FOOTER_LEGAL.warning],
    ["copyright", "Copyright", C.FOOTER_LEGAL.copyright],
  ];
  legal.forEach(([key, name, body], i) => w(legalCreate(key, name, body, i + 1)));
  w();
  w("DELETE FROM cms.stock_index_letters;");
  C.STOCK_INDEX_LETTERS.forEach((letter, i) => {
    w(stockLetterCreate(letter, `/stocks/${letter.toLowerCase()}`, i + 1));
  });
  w();
  w("DELETE FROM cms.stock_links;");
  C.STOCK_LINKS.forEach((label, i) => w(stockLinkCreate(label, "/stocks", i + 1)));

  w();
  w("COMMIT;");
  w();

  return out.join("\n");
}

/* --- run ------------------------------------------------------------------ */

const constants = await loadConstants();
const sql = build(constants);
writeFileSync(OUT, sql, "utf8");

const lines = sql.split("\n").length;
console.log(`Wrote ${path.relative(ROOT, OUT)} (${lines} lines) from ${CONSTANTS}`);
