# Bisdorf.org

Source for the personal portfolio at https://www.bisdorf.org.

The site presents software engineering projects, professional experience, a resume, and selected
public artifacts. It is built as a static Astro website and deployed through Cloudflare Pages.

## About Project

A portfolio entry starts as structured content and ends as a static page. Each project has a record for the index and can also carry a longer explanation, highlights, media or links. This lets a visitor scan the catalog by subject and then open an individual project to see what was built.

To trace one entry, find its ID in [data/projects.sql](data/projects.sql), then look for the same ID in [data/project-details.sql](data/project-details.sql). The first file supplies catalog metadata and resource links. The second supplies project-specific narrative. Both feed the site at build time, so a content change needs a new build before visitors see it.

## Technology and deployment

- **Frontend:** Astro 7, TypeScript, HTML, CSS, and browser JavaScript.
- **Content:** SQL seed files read at build time, with no production database service.
- **Hosting:** Cloudflare Pages, deployed from the **main** branch; Cloudflare DNS.
- **Automation:** npm, Prettier, GitHub Actions, Dependabot, CodeQL, and dependency review.

The project index supports search, sorting, and filters for organization, classification, and
programming language. Every project uses a shared detail-page template and its own canonical URL.

## Requirements and local development

Use Node.js **22.22.0 or newer** (see **.nvmrc**) and npm.

```bash
git clone https://github.com/joshuabisdorf/bisdorf-org.git
cd bisdorf-org
npm ci
npm run dev
```

The development server starts locally. For a production build and preview:

```bash
npm run build
npm run preview
```

To run the same source-formatting, hygiene, build, and generated-site checks used by CI:

```bash
npm run check
```

For full-history credential scanning, run **npm run preflight:history**. CI runs that scan in
addition to the normal check suite.

## Project content model

**The SQL seed files are the source of truth for all project metadata and detail pages.**
Astro loads them at build time using **src/data/projects.ts**:

| File                                       | Purpose                                                                                  |
| ------------------------------------------ | ---------------------------------------------------------------------------------------- |
| **data/projects.sql**                      | Project identity, summaries, routes, images, technologies, and resource links            |
| **data/project-details.sql**               | Overviews, implementation notes, highlights, additional details, sections, and videos    |
| **src/data/projects.ts**                   | SQL seed reader, typed project model, resource normalization, and sorting/filter helpers |
| **src/pages/projects/[...slug].astro**     | Generates each project URL from the SQL-backed project list                              |
| **src/components/ProjectDetailPage.astro** | Renders the shared project details, highlights, media, and resources                     |
| **src/pages/projects.astro**               | Renders the searchable, filterable project index                                         |
| **src/pages/sitemap.xml.ts**               | Lists the main-page and project sitemaps                                                 |

There is **no Markdown project content collection** and no separate SQL database to initialize.
The empty **src/content.config.ts** does not supply project metadata. A legacy
**body_markdown** column remains in the project seed but is not rendered by the current
project-detail template.

The seed currently uses the following tables:

- **projects:** core project metadata, classification, route, image and featured flag.
- **project_technologies:** ordered technology labels.
- **project_resources:** ordered links to repositories, releases, sites, and artifacts.
- **project_page_copy:** overview and “What I Built” copy.
- **project_highlights:** ordered implementation highlights.
- **project_extra_details:** labeled facts such as the latest release.
- **project_extra_sections:** longer titled sections for project details.
- **project_embedded_videos:** embedded video metadata.

At build time Node executes the two seeds in an in-memory SQLite database. SQLite enforces
primary keys, foreign keys, unique project paths, and per-project positions. The static site
requires no database service.

See [the SQL data guide](data/README.md) for the update process.

### Adding or changing a project

1. Add or edit the project in **data/projects.sql**, including its ID, summary, route, image
   metadata, technologies, and resources.
2. Add or edit its detail copy and ordered highlights in **data/project-details.sql**.
3. Add an image to **public/images/project-card-thumbnails/<project-id>.webp**, or set an
   explicit custom image path and alt text in the metadata.
4. Place distributable reports and presentations in **public/project-artifacts/** when
   applicable. Internal project links must point to files included in the static build.
5. Run **npm run check** and confirm the card, detail route, resource links, filters, and
   generated sitemap. The build and integrity checks validate generated site paths.

All project routes are generated by the shared Astro page; you do not need a separate page
file for each project.

### Secure AI Gateway portfolio entry

The [Secure AI Gateway project page](https://www.bisdorf.org/projects/personal/open-source/secure-ai-gateway)
documents the separately maintained security gateway. Its project text and release links live
in **data/projects.sql** and **data/project-details.sql**, not in this site's README.

The current stable gateway release is
[Secure AI Gateway v1.0.1](https://github.com/joshuabisdorf/secure-ai-gateway/releases/tag/v1.0.1).
Use the upstream release and version-tagged architecture documents for release-specific claims;
keep earlier releases available as historical resources.

## Public files and images

- **public/images/project-card-thumbnails/** contains project card images and its manifest.
- **public/project-artifacts/** contains publicly distributable reports and presentations.
- **public/resume.pdf** is the downloadable and inline-viewed resume.
- **public/og-image.png** and **public/favicon.svg** provide social previews and branding.
- **public/robots.txt** advertises the generated sitemap.

The default card image is
**/images/project-card-thumbnails/<project-id>.webp**. Project-specific metadata may
override its path and alt text. See
[the thumbnail guide](public/images/project-card-thumbnails/README.md).

## Routing, metadata, and site security

- **src/layouts/BaseLayout.astro** owns shared metadata, layouts, and initial theme selection.
- **src/components/Navbar.astro** manages navigation and persisted light/dark theme choice.
- **src/pages/sitemap.xml.ts** indexes **/pages/sitemap.xml** for main pages and **/projects/sitemap.xml** for SQL-backed project details.
- **public/\_headers** defines Cloudflare Pages response security headers, including Content
  Security Policy, X-Content-Type-Options, Referrer-Policy, Permissions-Policy, and
  X-Frame-Options.

When adding an external embed, update Content Security Policy intentionally and rerun checks.
The site does not require paid hosting integrations for local development.

## Repository verification

| Command                       | Purpose                                                                               |
| ----------------------------- | ------------------------------------------------------------------------------------- |
| **npm ci**                    | Install locked dependencies                                                           |
| **npm run format:check**      | Check supported files with Prettier                                                   |
| **npm run preflight**         | Check tracked-file hygiene, security headers, and high-confidence credential patterns |
| **npm run preflight:history** | Scan Git history for high-confidence credential patterns                              |
| **npm run build**             | Build the static Astro site                                                           |
| **npm run verify:site**       | Validate generated pages, assets, sitemap URLs, and local references                  |
| **npm run check**             | Run formatting, preflight, build, and site integrity checks                           |

CI also runs CodeQL and dependency review. Changes merged into **main** are deployed via
Cloudflare Pages.

## Source layout

```text
.github/workflows/     build, static analysis, and dependency review
data/                  SQL seed content and update instructions
public/                static images, PDF artifacts, resume, and headers
scripts/               repository preflight and built-site integrity checks
src/components/        navigation, footer, and shared project-page template
src/data/              SQL-backed project loader and helper utilities
src/layouts/           shared page layout and metadata
src/pages/             static routes, project index, project detail route, sitemap
src/styles/            global and page-level presentation
```

## Security, contributions, and licensing

Follow [STYLE.md](STYLE.md) for formatting and JSDoc conventions and [SECURITY.md](SECURITY.md)
for vulnerability reporting. Use pull requests and let CI verify changes before merging.

Software source and configuration are licensed under
[Apache License 2.0](LICENSE) with attribution in [NOTICE](NOTICE). Personal/portfolio copy,
images, and other creative artifacts are not automatically licensed as software; follow the
repository's licensing notice for those materials.
