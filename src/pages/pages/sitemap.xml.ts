import { sitemapResponse } from '../../lib/sitemap';

export function GET() {
  return sitemapResponse(['/', '/about', '/contact', '/projects', '/resume'], 'urls');
}
