import { notFound } from "next/navigation";

import ContentSectionScreen from "@/components/dashboard/ContentSectionScreen";
import SectionScreen from "@/components/dashboard/SectionScreen";
import { CONTENT_PAGE_ORDER, resolveContentSection, resolvePage } from "@/server/cms/pages";
import { resolveSection } from "@/server/cms/registry";

interface Params {
  params: Promise<{ page: string; section: string }>;
}

export function generateStaticParams() {
  return CONTENT_PAGE_ORDER.flatMap((page) =>
    (resolvePage(page)?.sectionOrder ?? []).map((section) => ({ page, section })),
  );
}

export async function generateMetadata({ params }: Params) {
  const { page, section } = await params;
  return {
    title:
      resolveContentSection(page, section)?.label ?? resolveSection(section)?.label ?? "Section",
  };
}

/**
 * One route for every section of every inner page. A section stored generically
 * is described by pages.ts; a home fold reused on the page (the FAQ, the
 * sticky nudge, the research reports) is edited through its registry.ts
 * definition, with the page named so the API reads this page's rows rather
 * than the home page's. The app promo is the exception: it is shared.
 */
export default async function PageSectionScreen({ params }: Params) {
  const { page, section } = await params;
  const def = resolvePage(page);
  if (!def || !def.sectionOrder.includes(section)) notFound();

  const content = resolveContentSection(page, section);
  if (content) {
    return <ContentSectionScreen page={page} pageLabel={def.label} section={content} />;
  }

  const shared = resolveSection(section);
  if (!shared) notFound();

  /* Stop Scrolling has one copy, the home page's, which the public payload
     serves to every page. Editing it from here edits that copy. */
  if (section === "app-promo") {
    return (
      <SectionScreen
        def={shared}
        pageLabel={def.label}
        backHref={`/dashboard/pages/${page}`}
        visibilityPage={page}
        notice="Shared: what you save here appears on every page that has this section. Hide/Show on the banner affects only this page."
      />
    );
  }

  return <SectionScreen def={shared} page={page} pageLabel={def.label} />;
}
