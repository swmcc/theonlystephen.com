# Theming Specification

## Overview

The site supports dark and light themes through CSS custom properties. Theme preference is persisted in localStorage and respects system preferences.

## Requirements

### THM-001: Theme System

The theming system SHALL use CSS custom properties (variables) for all colours.

Core colour variables MUST include:
- `--color-bg`: Primary background
- `--color-bg-secondary`: Secondary background (sections)
- `--color-surface`: Card/component background
- `--color-surface-elevated`: Elevated surface (hovers, dropdowns)
- `--color-border`: Default border colour
- `--color-border-hover`: Hover state border
- `--color-text`: Primary text colour
- `--color-text-muted`: Secondary text colour
- `--color-text-subtle`: Tertiary/hint text colour
- `--color-accent`: Primary accent colour
- `--color-accent-hover`: Accent hover state
- `--color-accent-secondary`: Secondary accent (pink)
- `--color-accent-tertiary`: Tertiary accent (teal)

Gradient variables MUST include:
- `--color-gradient-start`
- `--color-gradient-mid`
- `--color-gradient-end`

### THM-002: Dark Theme (Default)

Dark theme SHALL be the default when:
- No theme preference is stored
- System prefers dark colour scheme

Dark theme colours MUST provide:
- Dark backgrounds (#0a0a0f, #12121a, #1a1a24)
- Light text (#e8e8f0, #888898, #555568)
- Vibrant accents for contrast

### THM-003: Light Theme

Light theme SHALL be applied when:
- `data-theme="light"` attribute is set on `<html>`

Light theme colours MUST provide:
- Light backgrounds (#fafafa, #f5f5f5, #ffffff)
- Dark text (#171717, #525252, #a3a3a3)
- Adjusted accent colours for readability

### THM-004: Theme Persistence

Theme preference SHALL be stored in localStorage under key `theme`.

On page load (before render):
- Read `theme` from localStorage
- If not set, detect system preference via `prefers-color-scheme`
- Apply theme via `data-theme` attribute on `<html>`

### THM-005: Flash Prevention

Theme MUST be applied before page renders to prevent flash of wrong theme.

This SHALL be achieved via inline script in `<head>`:
```javascript
const theme = localStorage.getItem('theme') ||
  (window.matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark');
document.documentElement.setAttribute('data-theme', theme);
```

### THM-006: Typography

Typography variables SHALL include:
- `--font-sans`: Body font (Figtree)
- `--font-heading`: Heading font (Space Grotesk)
- `--font-mono`: Code font (SF Mono, Monaco, Fira Code)

Fonts SHALL be:
- Self-hosted via @font-face
- Variable weight where supported
- Display: swap for performance

### THM-007: Gradient Effects

Gradient text effect SHALL:
- Apply gradient background
- Use `background-clip: text`
- Make text transparent to show gradient

Gradient border effect SHALL:
- Use pseudo-element with gradient background
- Apply mask to show only border area
- Support any border-radius

## Scenarios

### SCN-THM-001: First Visit Dark System

**Given** user visits for first time
**And** system prefers dark mode
**When** page loads
**Then** dark theme SHALL be applied
**And** no flash of light theme SHALL occur

### SCN-THM-002: First Visit Light System

**Given** user visits for first time
**And** system prefers light mode
**When** page loads
**Then** light theme SHALL be applied
**And** no flash of dark theme SHALL occur

### SCN-THM-003: Stored Preference Override

**Given** localStorage has `theme: "light"`
**And** system prefers dark mode
**When** page loads
**Then** light theme SHALL be applied
**And** system preference SHALL be ignored

### SCN-THM-004: Gradient Text Rendering

**Given** element with `gradient-text` class
**When** rendered
**Then** text SHALL show gradient colours
**And** gradient SHALL be 135deg angle
**And** colours SHALL transition from start through mid to end

### SCN-THM-005: Glass Effect

**Given** element with `glass` class
**When** rendered in dark mode
**Then** background SHALL be semi-transparent dark
**And** backdrop-filter blur SHALL be applied

**When** rendered in light mode
**Then** background SHALL be semi-transparent white
**And** same blur effect SHALL apply

## Accessibility

Theme implementation SHALL:
- Maintain WCAG AA contrast ratios in both themes
- Not rely solely on colour to convey information
- Support high contrast mode gracefully
- Preserve focus indicators in both themes
