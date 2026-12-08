const site = 'https://www.bisdorf.org';

const toAbsoluteUrl = (path: string) => new URL(path, site).toString();

const escapeXml = (value: string) =>
  value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&apos;');

export function sitemapResponse(paths: string[], kind: 'index' | 'urls') {
  const [root, entry] = kind === 'index' ? ['sitemapindex', 'sitemap'] : ['urlset', 'url'];
  const entries = paths.map(
    (path) => `  <${entry}><loc>${escapeXml(toAbsoluteUrl(path))}</loc></${entry}>`,
  );
  const body = `<?xml version="1.0" encoding="UTF-8"?>
<${root} xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${entries.join('\n')}
</${root}>`;

  return new Response(body, {
    headers: {
      'Content-Type': 'application/xml; charset=utf-8',
    },
  });
}
