# AI Agent Workflows

Quick reference and guidelines for AI agents working on theonlystephen.com.

## Quick Reference Commands

```bash
# Development
make local.install   # Install dependencies
make local.run       # Start dev server (http://localhost:4321)
make local.build     # Production build

# Verification
make local.preview   # Preview production build

# Cleanup
make clean           # Remove build artifacts

# Deploy
make production.deploy  # Push to main (auto-deploys via GitHub Actions)
```

## Key Files

| File | Purpose |
|------|---------|
| `profile.yaml` | All CV data - experiences, skills, community, projects |
| `src/pages/index.astro` | Main page - imports and arranges all sections |
| `src/layouts/BaseLayout.astro` | HTML template with SEO meta tags |
| `src/styles/global.css` | CSS variables, animations, utility classes |
| `src/utils/profile.ts` | Profile data loader and TypeScript interfaces |
| `src/utils/logos.ts` | Company logo URL mappings |
| `astro.config.mjs` | Astro configuration (site URL, Vite plugins) |
| `.github/workflows/deploy.yml` | GitHub Pages deployment workflow |

## Component Map

| Component | Section | Key Props |
|-----------|---------|-----------|
| `Header.astro` | Navigation bar | name |
| `Hero.astro` | Intro section | name, tagline, location, summary, email, linkedin |
| `Timeline.astro` | Experience section | experiences[] |
| `TimelineItem.astro` | Single job entry | experience, index, isFirst, isLast |
| `Skills.astro` | Skills & talks | skills[], publications[] |
| `Community.astro` | Meetup involvement | community[] |
| `Projects.astro` | Projects CTA | website |
| `Footer.astro` | Site footer | name, email, linkedin, website |

## Implementation Guidelines

### Adding New Experience

1. Edit `profile.yaml` - add entry to `experience:` array
2. Required fields: `company`, `role`, `start`, `end`
3. Optional fields: `location`, `description`, `achievements[]`, `technologies[]`
4. For company logo: update `src/utils/logos.ts` if needed

```yaml
experience:
  - company: NewCo
    role: Senior Engineer
    location: Belfast
    start: January 2025
    end: Present
    description: >
      Description of role and responsibilities.
    technologies:
      - Python
      - Kubernetes
```

### Adding New Skills

Skills are categorised in `Skills.astro`. To add:

1. Edit the `skillCategories` object in `src/components/Skills.astro`
2. Add to existing category or create new one
3. For new category: add entry to `categoryIcons` and `categoryColors`

### Updating Profile Information

Edit `profile.yaml` root-level fields:

- `name`, `tagline`, `location` - Hero section
- `email`, `linkedin`, `personal_website` - Contact links
- `summary` - Hero description
- `skills[]` - Currently unused (categories in Skills.astro)
- `publications[]` - Past talks section

### Styling Changes

1. Theme colours: edit CSS variables in `src/styles/global.css`
2. Component styles: edit `<style>` block in respective `.astro` file
3. Global utilities: add to `src/styles/global.css`

### Testing Changes

1. Run `make local.run` to start dev server
2. Check both dark and light themes (toggle in browser)
3. Test responsive layout at mobile/tablet/desktop widths
4. Verify animations work (scroll-triggered)
5. Run `make local.build` to ensure production build succeeds

## Common Tasks

### Update CV Data

```bash
# Edit profile data
vim profile.yaml

# Verify changes
make local.run
# Check at http://localhost:4321

# Deploy
git add profile.yaml
git commit -m ":memo: Update experience section"
make production.deploy
```

### Add New Section

1. Create component in `src/components/NewSection.astro`
2. Import and add to `src/pages/index.astro`
3. Add navigation link in `Header.astro` if needed
4. Style using CSS variables for theme consistency

### Update Theme Colours

Edit `src/styles/global.css`:

```css
:root {
  --color-accent: #6366f1;  /* Primary accent */
  --color-accent-secondary: #ec4899;  /* Secondary accent */
  /* ... */
}

[data-theme='light'] {
  --color-accent: #4f46e5;
  /* ... */
}
```

### Add Company Logo

Edit `src/utils/logos.ts`:

```typescript
const companyLogos: Record<string, string> = {
  // ...existing entries
  'NewCompany': 'https://logo.clearbit.com/newcompany.com',
  // OR for local logos:
  'LocalCo': '/localco-logo.png',  // Place in public/
};
```

## Data Types Reference

```typescript
interface Profile {
  name: string;
  tagline: string;
  location: string;
  email: string;
  personal_website: string;
  linkedin: string;
  company: string;
  summary: string;
  skills: string[];
  publications: string[];
  experience: Experience[];
  community: Community[];
  projects: Project[];
}

interface Experience {
  company: string;
  role: string;
  location?: string;
  start: string;
  end: string;
  description?: string;
  achievements?: string[];
  technologies?: string[];
  previous_role?: { role: string; start: string; end: string; description?: string };
}

interface Community {
  name: string;
  role: string;
  description: string;
  url?: string;
  active: boolean;
  status?: string;
}

interface Project {
  name: string;
  description: string;
  url?: string;
  technologies?: string[];
}
```

## Deployment

The site auto-deploys on push to `main`:

1. GitHub Actions triggers on push
2. Runs `npm ci` and `npm run build`
3. Uploads `./dist` to GitHub Pages
4. Site updates at https://theonlystephen.com

Custom domain is configured via `public/CNAME`.
