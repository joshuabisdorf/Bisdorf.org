import { sitemapResponse } from '../lib/sitemap';

export function GET() {
  return sitemapResponse(['/pages/sitemap.xml', '/projects/sitemap.xml'], 'index');
}
