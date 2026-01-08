# Timeline Specification

## Overview

The Timeline component displays professional experience in a chronological, searchable format. It renders job history with visual timeline markers, company information, and technology tags.

## Requirements

### TML-001: Timeline Display

The Timeline component SHALL:
- Display all experience entries from profile data
- Render entries in chronological order (most recent first)
- Show visual timeline connector between entries
- Distinguish current position from past positions

### TML-002: Timeline Item Content

Each timeline item SHALL display:
- Company name
- Job title/role
- Date range (start - end)
- Calculated duration
- Location (if provided)
- Description (if provided)
- Technology tags (if provided)

Each timeline item MAY display:
- Company logo (from logo mapping or initials fallback)
- Achievement list
- Previous role at same company

### TML-003: Timeline Search

The Timeline component SHALL provide:
- Text search input for filtering positions
- Real-time filtering as user types
- Results count display

Search SHALL filter across:
- Company name
- Job title/role
- Description text
- Location
- Technologies

### TML-004: Search Behaviour

**When** user enters search text:
- Matching entries SHALL remain visible
- Non-matching entries SHALL be hidden
- Results count SHALL update to show "X of Y positions"

**When** search yields no results:
- Timeline SHALL be hidden
- "No positions match" message SHALL display
- Reset button SHALL be provided

**When** search is cleared:
- All entries SHALL become visible
- Count SHALL show "Showing all X positions"

### TML-005: Responsive Layout

The timeline SHALL adapt to screen size:

**Mobile (< 768px):**
- Single column layout
- Timeline line on left side
- Full-width cards

**Desktop (>= 768px):**
- Centered timeline line
- Cards alternate left/right
- Timeline nodes centered on line

### TML-006: Visual States

Timeline nodes SHALL indicate:
- Current position: Filled accent colour with glow effect
- Past positions: Outline style with accent border

Timeline items SHALL:
- Animate on scroll into viewport
- Have hover state with elevated shadow
- Show technology tags with hover highlight

### TML-007: Company Logo Display

For each timeline item:
- IF logo URL exists in mapping: display logo image
- ELSE: display initials in coloured circle

Initials SHALL be:
- 1-2 characters
- First letters of company words
- Uppercase

## Scenarios

### SCN-TML-001: Render Full Timeline

**Given** profile data with 20 experience entries
**When** Timeline component renders
**Then** all 20 entries SHALL be displayed
**And** entries SHALL be in chronological order
**And** first entry SHALL show as "current" (if end="Present")

### SCN-TML-002: Search for Technology

**Given** timeline with various entries including Ruby positions
**When** user types "ruby" in search
**Then** only entries with Ruby in technologies SHALL show
**And** count SHALL display matching number
**And** other entries SHALL be hidden

### SCN-TML-003: Search No Results

**Given** timeline with various entries
**When** user searches for "nonexistent-technology"
**Then** no entries SHALL be visible
**And** "No positions match" message SHALL display
**And** "Reset filters" button SHALL be visible
**And** clicking reset SHALL show all entries

### SCN-TML-004: Mobile Layout

**Given** viewport width < 768px
**When** timeline renders
**Then** all cards SHALL be full-width
**And** timeline line SHALL be on left
**And** search bar SHALL be full-width

### SCN-TML-005: Scroll Animation

**Given** timeline entries below viewport
**When** user scrolls entries into view
**Then** entries SHALL animate with fade-in-up effect
**And** animation SHALL respect reduced-motion preference

### SCN-TML-006: Company Without Logo

**Given** experience at company not in logo mapping
**When** timeline item renders
**Then** company initials SHALL be displayed
**And** initials SHALL be styled in accent colour
**And** fallback circle SHALL maintain consistent size

## Accessibility

The timeline SHALL:
- Use semantic HTML (section, headings)
- Provide visible focus states
- Support keyboard navigation
- Respect `prefers-reduced-motion`
- Have proper ARIA labels on interactive elements
- Maintain colour contrast ratios (WCAG AA)
