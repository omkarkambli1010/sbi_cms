import { svgSize, type ImageSize } from "./imageSpec";

/* The browser half of the size check: reading pixels needs the DOM. */

function load(url: string): Promise<{ width: number; height: number } | null> {
  return new Promise((resolve) => {
    const image = new Image();
    image.onload = () => resolve({ width: image.naturalWidth, height: image.naturalHeight });
    image.onerror = () => resolve(null);
    image.src = url;
  });
}

/** 0×0 when the file is not a readable picture. */
export async function measureFile(file: File): Promise<ImageSize> {
  if (file.type === "image/svg+xml") return { ...svgSize(await file.text()), vector: true };

  const url = URL.createObjectURL(file);
  try {
    const size = await load(url);
    return { width: size?.width ?? 0, height: size?.height ?? 0, vector: false };
  } finally {
    URL.revokeObjectURL(url);
  }
}

/** A stored picture, or null when it cannot be loaded from here. */
export async function measureUrl(url: string, mimeType: string): Promise<ImageSize | null> {
  const size = await load(url);
  if (!size || !size.width || !size.height) return null;

  return { ...size, vector: mimeType === "image/svg+xml" };
}
