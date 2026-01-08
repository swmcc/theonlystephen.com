# Layout Specification

## Overview

The site uses a single-page layout with distinct sections for Hero, Timeline (Experience), Skills, Community, and Projects. Navigation allows smooth scrolling between sections.

## Requirements

### LAY-001: Page Structure

The page SHALL consist of these sections in order:
1. Header (fixed navigation)
2. Hero (full viewport intro)
3. Experience Timeline
4. Skills & Talks
5. Community
6. Projects
7. Footer

### LAY-002: Base Layout

The BaseLayout component SHALL:
- Set proper HTML document structure
- Include SEO meta tags (description, Open Graph, Twitter Card)
- Set canonical URL
- Include favicon
- Apply global styles
- Set viewport meta tag
- Include theme initialisation script
- Include scroll animation observer script

### LAY-003: Container

The container class SHALL:
- Limit max-width to 1200px
- Center horizontally with auto margins
- Apply horizontal padding (1.5rem)
- Be reusable across sections

### LAY-004: Section Styling

Each section SHALL:
- Have vertical padding (5rem default)
- Use container for content width
- Have optional alternate background colour

Sections with alternate backgrounds:
- Skills: `var(--color-bg-secondary)`
- Projects: `var(--color-bg-secondary)`

### LAY-005: Header Navigation

The Header component SHALL:
- Be fixed to top of viewport
- Have glass effect background
- Contain site name/logo
- Show smooth scroll links to sections

Header links SHALL navigate to:
- Experience (#experience)
- Skills (#skills)
- Community (#community)
- Projects (#projects)

### LAY-006: Hero Section

The Hero section SHALL:
- Fill minimum viewport height
- Center content vertically
- Display avatar image
- Show name with gradient text
- Show tagline and location
- Include summary paragraph
- Provide CTA buttons (email, LinkedIn, view timeline)
- Include scroll indicator animation

### LAY-007: Section Titles

Section titles SHALL:
- Use gradient text effect
- Have decorative line extending to right
- Be animated on scroll into view
- Use heading font family

### LAY-008: Responsive Design

Layout SHALL be responsive at breakpoints:

**Mobile (< 768px):**
- Single column layouts
- Stacked navigation
- Full-width cards
- Reduced padding

**Desktop (>= 768px):**
- Multi-column grids where appropriate
- Horizontal navigation
- Side-by-side layouts
- Standard padding

### LAY-009: Scroll Animation

Elements with `data-animate` attribute SHALL:
- Start invisible (opacity: 0)
- Animate into view when intersecting viewport
- Support animation types: fade-in-up, fade-in, slide-in-left
- Respect `prefers-reduced-motion` setting

Animation observer SHALL:
- Trigger at 10% intersection threshold
- Have 50px bottom margin
- Add `visible` class when triggered
- Add appropriate animation class

### LAY-010: Footer

The Footer component SHALL:
- Display name and copyright
- Include contact links (email, LinkedIn, personal site)
- Be styled consistently with site theme

## Scenarios

### SCN-LAY-001: Initial Page Load

**Given** user navigates to site
**When** page loads
**Then** Hero section SHALL be visible
**And** Header SHALL be fixed at top
**And** scroll indicator SHALL be animated

### SCN-LAY-002: Section Navigation

**Given** user is on Hero section
**When** user clicks "Experience" in navigation
**Then** page SHALL smooth scroll to Experience section
**And** scroll padding SHALL prevent header overlap

### SCN-LAY-003: Scroll Animations

**Given** page has loaded with sections below fold
**When** user scrolls to Skills section
**Then** section title SHALL animate in
**And** bento grid cards SHALL animate in sequence
**And** animations SHALL be smooth

### SCN-LAY-004: Mobile Layout

**Given** viewport width < 768px
**When** page renders
**Then** Hero CTA buttons SHALL stack vertically
**And** Skills bento grid SHALL be single column
**And** Community cards SHALL be single column

### SCN-LAY-005: Reduced Motion

**Given** user has `prefers-reduced-motion: reduce`
**When** page loads
**Then** all animations SHALL be disabled or instant
**And** scroll behaviour SHALL be auto (not smooth)
**And** no visual motion effects SHALL occur

### SCN-LAY-006: SEO Meta Tags

**Given** BaseLayout renders
**When** examining `<head>`
**Then** title tag SHALL contain name and tagline
**And** meta description SHALL be present
**And** Open Graph tags SHALL include type, url, title, description
**And** Twitter card tags SHALL be present
**And** canonical URL SHALL be set

## Component Props

### BaseLayout
```typescript
interface Props {
  title: string;      // Page title
  description?: string; // Meta description (default: generic tagline)
}
```

### Header
```typescript
interface Props {
  name: string;  // Site/person name
}
```

### Hero
```typescript
interface Props {
  name: string;
  tagline: string;
  location: string;
  summary: string;
  email: string;
  linkedin: string;
}
```

### Footer
```typescript
interface Props {
  name: string;
  email: string;
  linkedin: string;
  website: string;
}
```
