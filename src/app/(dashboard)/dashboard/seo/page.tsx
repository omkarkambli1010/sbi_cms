import Link from "next/link";

import SeoFilesScreen from "@/components/dashboard/SeoFilesScreen";
import styles from "@/components/dashboard/SeoFilesScreen.module.css";
import { SEO_PAGES } from "@/server/cms/seoPages";

export const metadata = { title: "SEO" };

export default function SeoHub() {
  return (
    <>
      <h1>SEO</h1>
      <p className={styles.help}>
        Each page has its own meta title, meta description, keywords, canonical URL, social card and robots setting.
      </p>
      <ul className={styles.list}>
        {SEO_PAGES.map((page) => (
          <li key={page.slug} className={styles.item}>
            <div>
              <div className={styles.name}>{page.label}</div>
              <div className={styles.meta}>{page.route}</div>
            </div>
            <div className={styles.actions}>
              <Link href={`/dashboard/seo/${page.slug}`}>Edit meta title &amp; description</Link>
            </div>
          </li>
        ))}
      </ul>
      <SeoFilesScreen />
    </>
  );
}
