import { projects } from '../../data/projects';
import { sitemapResponse } from '../../lib/sitemap';

export function GET() {
  const paths = projects.map((project) => project.detail.path).sort((a, b) => a.localeCompare(b));
  return sitemapResponse(paths, 'urls');
}
