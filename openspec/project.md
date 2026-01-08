# Project: theonlystephen.com

## Overview

Personal CV/portfolio website for Stephen McCullough - a Principal Engineer, Cloud Architect, and Agentic Systems specialist. The site displays professional experience, skills, community involvement, and projects in a modern, responsive design with dark/light theme support.

## Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Astro 5 (Static Site Generator) |
| Styling | Tailwind CSS v4 |
| Language | TypeScript |
| Data Source | YAML (profile.yaml) |
| Build Tool | Vite |
| Deployment | GitHub Pages |
| CI/CD | GitHub Actions |

## Architecture

```
theonlystephen.com/
├── src/
│   ├── components/        # Astro components
│   │   ├── Community.astro    # Community involvement section
│   │   ├── Footer.astro       # Site footer
│   │   ├── Header.astro       # Navigation header
│   │   ├── Hero.astro         # Hero section with intro
│   │   ├── Projects.astro     # Projects CTA section
│   │   ├── Skills.astro       # Skills & talks bento grid
│   │   ├── Timeline.astro     # Experience timeline container
│   │   └── TimelineItem.astro # Individual timeline entry
│   ├── layouts/
│   │   └── BaseLayout.astro   # Base HTML layout with SEO
│   ├── pages/
│   │   └── index.astro        # Main page
│   ├── styles/
│   │   └── global.css         # Global styles & CSS variables
│   └── utils/
│       ├── logos.ts           # Company logo mappings
│       └── profile.ts         # Profile data loader & utilities
├── public/                    # Static assets (logos, favicon)
├── profile.yaml               # CV/profile data source
├── astro.config.mjs           # Astro configuration
├── Makefile                   # Development commands
└── package.json               # Dependencies
```

### Data Flow

1. `profile.yaml` contains all CV data (experience, skills, community, etc.)
2. `profile.ts` loads and parses YAML data at build time
3. Components receive typed data via Astro props
4. Static HTML is generated at build time

### Theming

- CSS variables define colour palette in `global.css`
- Dark mode is default; light mode via `[data-theme='light']`
- Theme preference stored in localStorage

## Git Commit Conventions

Use gitmoji format for commit messages:

| Emoji | Code | Usage |
|-------|------|-------|
| :sparkles: | `:sparkles:` | New feature |
| :bug: | `:bug:` | Bug fix |
| :art: | `:art:` | Improve structure/format |
| :zap: | `:zap:` | Performance improvement |
| :fire: | `:fire:` | Remove code/files |
| :memo: | `:memo:` | Documentation |
| :lipstick: | `:lipstick:` | UI/style updates |
| :recycle: | `:recycle:` | Refactor code |
| :wrench: | `:wrench:` | Configuration changes |
| :construction: | `:construction:` | Work in progress |
| :rocket: | `:rocket:` | Deployment |
| :package: | `:package:` | Dependencies |

Example: `:sparkles: Add PDF export feature for CV`

## Code Conventions

### Astro Components

- Use TypeScript interfaces for props
- Destructure props in frontmatter
- Co-locate component styles using `<style>` tags
- Use CSS variables for theming consistency

```astro
---
interface Props {
  title: string;
  description?: string;
}

const { title, description = 'Default' } = Astro.props;
---

<div class="component">
  <h2>{title}</h2>
  <p>{description}</p>
</div>

<style>
  .component {
    color: var(--color-text);
  }
</style>
```

### TypeScript

- Define interfaces for all data structures
- Export types from utility modules
- Use strict null checks

### CSS/Tailwind

- Use CSS variables (`var(--color-*)`) for colours
- Prefer utility classes for common patterns
- Use component-scoped styles for complex layouts
- Support both light and dark themes

### Data (profile.yaml)

- Maintain consistent structure for experience entries
- Include all required fields (company, role, start, end)
- Use ISO date format or "Month Year" strings

## Commands

| Command | Description |
|---------|-------------|
| `make local.install` | Install npm dependencies |
| `make local.run` | Start development server |
| `make local.build` | Build for production |
| `make local.preview` | Preview production build |
| `make clean` | Remove build artifacts |
| `make production.deploy` | Push to main (triggers deploy) |
| `make production.logs` | View recent GitHub Actions runs |
| `make help` | Show all available targets |

### Quick Start

```bash
make local.install
make local.run
# Visit http://localhost:4321
```

### Build & Deploy

```bash
make local.build      # Build static files to ./dist
make production.deploy # Push to main, GitHub Actions deploys
```
