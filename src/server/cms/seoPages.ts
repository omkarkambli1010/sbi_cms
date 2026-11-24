/**
 * Every page that has SEO metadata: the home page plus each inner page. One
 * list, so a page added to pages.ts shows up on the SEO hub without a second
 * edit. Free of `server-only`: the dashboard imports it.
 */

import { CONTENT_PAGES, CONTENT_PAGE_ORDER } from "./pages";

export interface SeoPage {
  readonly slug: string;
  readonly label: string;
  readonly route: string;
}

export const SEO_PAGES: readonly SeoPage[] = [
  { slug: "home", label: "Home", route: "/" },
  ...CONTENT_PAGE_ORDER.map((slug) => ({
    slug,
    label: CONTENT_PAGES[slug].label,
    route: CONTENT_PAGES[slug].route,
  })),
];
