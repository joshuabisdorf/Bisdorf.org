import fs from 'node:fs';
import { DatabaseSync, type SQLOutputValue } from 'node:sqlite';

export type ProjectResourceKind =
  'artifact' | 'repository' | 'specification' | 'website' | 'video' | 'resource';

export type ProjectResource = {
  label: string;
  href?: string;
  note?: string;
  kind: ProjectResourceKind;
};

export type ProjectImage = {
  src: string;
  alt: string;
  label: string;
  accent: string;
};

export type ProjectExtraDetail = {
  label: string;
  value: string;
};

export type ProjectExtraSection = {
  title: string;
  content: string;
};

export type ProjectEmbeddedVideo = {
  title: string;
  src: string;
};

export type Project = {
  id: string;
  title: string;
  organization: string;
  classification: string;
  season?: string;
  summary: string;
  technologies: string[];
  detail: {
    slug: string;
    path: string;
  };
  resources?: ProjectResource[];
  image?: Partial<ProjectImage>;
  featured?: boolean;
  overview?: string;
  whatBuilt?: string;
  highlights?: string[];
  extraDetails?: ProjectExtraDetail[];
  extraSections?: ProjectExtraSection[];
  embeddedVideos?: ProjectEmbeddedVideo[];
};

export type ProjectCourseClassificationOption = {
  value: string;
  slug: string;
  label: string;
  organization: string;
  classification: string;
};

type ResourceRow = ProjectResource & { position: number };
type TechnologyRow = { technology: string; position: number };
type HighlightRow = { body: string; position: number };
type ExtraDetailRow = ProjectExtraDetail & { position: number };
type ExtraSectionRow = ProjectExtraSection & { position: number };
type EmbeddedVideoRow = ProjectEmbeddedVideo & { position: number };

type ProjectDraft = Project & {
  resourceRows: ResourceRow[];
  technologyRows: TechnologyRow[];
  highlightRows: HighlightRow[];
  extraDetailRows: ExtraDetailRow[];
  extraSectionRows: ExtraSectionRow[];
  embeddedVideoRows: EmbeddedVideoRow[];
};

const fallbackAccent = '#8ab4ff';
const restrictedCourseworkRepositoryLabel = 'School-restricted GitHub repository';
const restrictedCourseworkRepositoryNote =
  'Private coursework repository; access is restricted. Contact me for more details.';
const courseRepositoryOwner = 'joshuabisdorf';

const seasonOrder: Record<string, number> = {
  Winter: 1,
  Spring: 2,
  Summer: 3,
  Fall: 4,
};

/** Project data loaded from the committed SQL seeds at Astro build time. */
export const projects = loadProjectsFromSql();

/**
 * Look up a project by its stable SQL identifier.
 *
 * @param id - Project identifier used across both SQL seed files.
 * @returns The matching project with its ordered detail data.
 * @throws Error if the seed does not contain the requested project.
 */
export function getProjectById(id: string): Project {
  const project = projects.find((candidate) => candidate.id === id);

  if (!project) {
    throw new Error(`Missing project in SQL data: ${id}`);
  }

  return project;
}

/**
 * Resolve project imagery, falling back to the standard project card asset.
 *
 * @param project - Project with optional image overrides.
 * @returns Complete image metadata for cards and detail pages.
 */
export function getProjectImage(project: Project): ProjectImage {
  return {
    src: project.image?.src || `/images/project-card-thumbnails/${project.id}.webp`,
    alt: project.image?.alt || `${project.title} project thumbnail`,
    label: project.image?.label || project.title,
    accent: project.image?.accent || fallbackAccent,
  };
}

/** Return the displayed season, or an empty string if none is available. */
export function getProjectSeason(project: Pick<Project, 'season'>): string {
  return project.season || '';
}

/**
 * Convert a season label into a sortable chronological key.
 *
 * @returns Zero for an absent or unrecognized season.
 */
export function getSeasonSortValue(project: Pick<Project, 'season'>): number {
  if (!project.season) {
    return 0;
  }

  const [season, yearString] = project.season.split(/\s+/);
  const year = Number.parseInt(yearString || '', 10);

  if (!Number.isFinite(year)) {
    return 0;
  }

  return year * 10 + (seasonOrder[season] || 0);
}

/**
 * Resolve a classification slug from project metadata or a display label.
 *
 * Prefers the explicit SQL-backed detail slug when a project is provided.
 * @returns Empty string for an absent project or label.
 */
export function getProjectClassificationSlug(
  project: Pick<Project, 'detail' | 'classification'> | string | undefined | null,
): string {
  if (!project) {
    return '';
  }

  if (typeof project === 'string') {
    return slugify(project);
  }

  return project.detail?.slug || slugify(project.classification);
}

/** Return the canonical classification slug used by project filters. */
export function getProjectClassificationValue(
  project: Pick<Project, 'classification' | 'detail'>,
): string {
  return getProjectClassificationSlug(project);
}

/** Format the classification label with the class name only. */
export function getProjectClassificationLabel(project: Pick<Project, 'classification'>): string {
  return project.classification;
}

/**
 * Build distinct classification filter options across organizations.
 *
 * Groups by organization and slug, then sorts options for display.
 */
export function getProjectCourseClassificationOptions(
  projectsToGroup: Project[],
): ProjectCourseClassificationOption[] {
  const options = new Map<string, ProjectCourseClassificationOption>();

  for (const project of projectsToGroup) {
    const slug = getProjectClassificationSlug(project);
    const key = `${project.organization}:${slug}`;

    if (!options.has(key)) {
      options.set(key, {
        value: slug,
        slug,
        label: getProjectClassificationLabel(project),
        organization: project.organization,
        classification: project.classification,
      });
    }
  }

  return [...options.values()].sort((a, b) => {
    return a.label.localeCompare(b.label) || a.organization.localeCompare(b.organization);
  });
}

/**
 * Execute the committed seeds in a fresh database for each build. SQLite
 * checks keys and relationships before Astro receives the project collection.
 */
function loadProjectsFromSql(): Project[] {
  const db = new DatabaseSync(':memory:', { enableForeignKeyConstraints: true });
  try {
    for (const file of ['data/projects.sql', 'data/project-details.sql']) {
      db.exec(fs.readFileSync(file, 'utf8'));
    }
    return readProjects(db);
  } finally {
    db.close();
  }
}

function readProjects(db: DatabaseSync): Project[] {
  const drafts = new Map<string, ProjectDraft>();

  for (const row of db.prepare('SELECT * FROM projects').all()) {
    const id = asString(row.id);
    const title = asString(row.title);
    const organization = asString(row.organization);
    const classification = asString(row.classification);
    const season = asOptionalString(row.season);
    const summary = asString(row.summary);
    const detailSlug = asString(row.detail_slug);
    const detailPath = asString(row.detail_path);
    const featured = Boolean(asNumber(row.featured));
    const imageSrc = asOptionalString(row.image_src);
    const imageAlt = asOptionalString(row.image_alt);
    const imageLabel = asOptionalString(row.image_label);
    const imageAccent = asOptionalString(row.image_accent);
    const image = buildImage({ imageSrc, imageAlt, imageLabel, imageAccent });

    drafts.set(id, {
      id,
      title,
      organization,
      classification,
      ...(season ? { season } : {}),
      summary,
      technologies: [],
      detail: {
        slug: detailSlug,
        path: detailPath,
      },
      ...(Object.keys(image).length > 0 ? { image } : {}),
      ...(featured ? { featured } : {}),
      resourceRows: [],
      technologyRows: [],
      highlightRows: [],
      extraDetailRows: [],
      extraSectionRows: [],
      embeddedVideoRows: [],
    });
  }

  for (const row of db.prepare('SELECT * FROM project_technologies').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.technologyRows.push({
      technology: asString(row.technology),
      position: asNumber(row.position),
    });
  }

  for (const row of db.prepare('SELECT * FROM project_resources').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    const href = asOptionalString(row.href);
    const note = asOptionalString(row.note);
    const resource = normalizeProjectResource(project, {
      label: asString(row.label),
      ...(href ? { href } : {}),
      kind: asString(row.kind) as ProjectResourceKind,
      ...(note ? { note } : {}),
      position: asNumber(row.position),
    });

    project.resourceRows.push(resource);
  }

  for (const row of db.prepare('SELECT * FROM project_page_copy').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.overview = asOptionalString(row.overview);
    project.whatBuilt = asOptionalString(row.what_built);
  }

  for (const row of db.prepare('SELECT * FROM project_highlights').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.highlightRows.push({
      body: asString(row.body),
      position: asNumber(row.position),
    });
  }

  for (const row of db.prepare('SELECT * FROM project_extra_details').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.extraDetailRows.push({
      label: asString(row.label),
      value: asString(row.value),
      position: asNumber(row.position),
    });
  }

  for (const row of db.prepare('SELECT * FROM project_extra_sections').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.extraSectionRows.push({
      title: asString(row.title),
      content: asString(row.content),
      position: asNumber(row.position),
    });
  }

  for (const row of db.prepare('SELECT * FROM project_embedded_videos').all()) {
    const project = drafts.get(asString(row.project_id));

    if (!project) {
      continue;
    }

    project.embeddedVideoRows.push({
      title: asString(row.title),
      src: asString(row.src),
      position: asNumber(row.position),
    });
  }

  return [...drafts.values()]
    .map(
      ({
        resourceRows,
        technologyRows,
        highlightRows,
        extraDetailRows,
        extraSectionRows,
        embeddedVideoRows,
        ...project
      }) => {
        const technologies = technologyRows
          .sort((a, b) => a.position - b.position)
          .map(({ technology }) => technology);
        const resources = resourceRows
          .sort((a, b) => a.position - b.position)
          .map(({ position: _position, ...resource }) => resource);
        const highlights = highlightRows
          .sort((a, b) => a.position - b.position)
          .map(({ body }) => body);
        const extraDetails = extraDetailRows
          .sort((a, b) => a.position - b.position)
          .map(({ position: _position, ...detail }) => detail);
        const extraSections = extraSectionRows
          .sort((a, b) => a.position - b.position)
          .map(({ position: _position, ...section }) => section);
        const embeddedVideos = embeddedVideoRows
          .sort((a, b) => a.position - b.position)
          .map(({ position: _position, ...video }) => video);

        return {
          ...project,
          technologies,
          ...(resources.length > 0 ? { resources } : {}),
          ...(highlights.length > 0 ? { highlights } : {}),
          ...(extraDetails.length > 0 ? { extraDetails } : {}),
          ...(extraSections.length > 0 ? { extraSections } : {}),
          ...(embeddedVideos.length > 0 ? { embeddedVideos } : {}),
        };
      },
    )
    .sort((a, b) => a.title.localeCompare(b.title));
}

/** Redact restricted coursework repository labels in public project resources. */
function normalizeProjectResource(project: ProjectDraft, resource: ResourceRow): ResourceRow {
  if (!isRestrictedCourseworkRepository(project, resource)) {
    return resource;
  }

  return {
    ...resource,
    label: restrictedCourseworkRepositoryLabel,
    note: resource.note || restrictedCourseworkRepositoryNote,
  };
}

/** Identify University of Michigan coursework repository links that must be presented as restricted. */
function isRestrictedCourseworkRepository(
  project: Pick<Project, 'organization'>,
  resource: ProjectResource,
): boolean {
  return (
    project.organization === 'University of Michigan' &&
    resource.kind === 'repository' &&
    Boolean(resource.href?.includes(courseRepositoryOwner))
  );
}

function buildImage({
  imageSrc,
  imageAlt,
  imageLabel,
  imageAccent,
}: {
  imageSrc?: string;
  imageAlt?: string;
  imageLabel?: string;
  imageAccent?: string;
}): Partial<ProjectImage> {
  return {
    ...(imageSrc ? { src: imageSrc } : {}),
    ...(imageAlt ? { alt: imageAlt } : {}),
    ...(imageLabel ? { label: imageLabel } : {}),
    ...(imageAccent ? { accent: imageAccent } : {}),
  };
}

function asString(value: SQLOutputValue): string {
  if (typeof value === 'string') {
    return value;
  }

  if (typeof value === 'number') {
    return String(value);
  }

  return '';
}

function asOptionalString(value: SQLOutputValue): string | undefined {
  const stringValue = asString(value).trim();

  return stringValue || undefined;
}

function asNumber(value: SQLOutputValue): number {
  if (typeof value === 'number') {
    return value;
  }

  const numberValue = Number(value);

  return Number.isFinite(numberValue) ? numberValue : 0;
}

/** Normalize a display label to a lowercase, URL-safe classification slug. */
function slugify(value: string): string {
  return value
    .toLowerCase()
    .replace(/&/g, 'and')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}
