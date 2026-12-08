import { projects } from '../data/projects';

const site = 'https://www.bisdorf.org';
const baseRoutes = ['/', '/about', '/projects', '/resume', '/contact'];

const toAbsoluteUrl = (path: string) => new URL(path, site).toString();

const escapeXml = (value: string) =>
  value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&apos;');

export async function GET() {
  const sitemapRoutes = [...baseRoutes, ...projects.map((project) => project.detail.path)].sort(
    (a, b) => a.localeCompare(b),
  );

  const body = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${sitemapRoutes
  .map(
    (route) => `  <url>
    <loc>${escapeXml(toAbsoluteUrl(route))}</loc>
  </url>`,
  )
  .join('\n')}
</urlset>`;

  return new Response(body, {
    headers: {
      'Content-Type': 'application/xml; charset=utf-8',
    },
  });
}
