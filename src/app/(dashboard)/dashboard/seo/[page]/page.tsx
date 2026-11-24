import { notFound } from "next/navigation";

import SeoScreen from "@/components/dashboard/SeoScreen";
import { SEO_PAGES } from "@/server/cms/seoPages";

interface Params {
  params: Promise<{ page: string }>;
}

export async function generateMetadata({ params }: Params) {
  const slug = (await params).page;
  const page = SEO_PAGES.find((p) => p.slug === slug);
  return { title: page ? `${page.label} — SEO` : "SEO" };
}

/** Meta title, description and the rest of one page's SEO, for any page. */
export default async function PageSeoScreen({ params }: Params) {
  const slug = (await params).page;
  const page = SEO_PAGES.find((p) => p.slug === slug);
  if (!page) notFound();
  return <SeoScreen slug={slug} pageLabel={page.label} />;
}
