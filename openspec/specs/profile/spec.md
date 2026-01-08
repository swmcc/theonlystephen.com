# Profile Data Specification

## Overview

The profile system manages all CV/portfolio data through a YAML configuration file. The data is loaded at build time and distributed to components via typed props.

## Requirements

### PRF-001: Profile Data Source

The system SHALL load all profile data from `profile.yaml` at the project root.

The profile data MUST include:
- Personal information (name, tagline, location, email)
- Professional links (LinkedIn, personal website, company)
- Summary text
- Skills list
- Publications/talks list
- Experience array
- Community involvement array
- Projects array

### PRF-002: Data Loading

The `loadProfile()` function SHALL:
- Read `profile.yaml` from the project root
- Parse YAML content into typed TypeScript object
- Return a `Profile` interface-compliant object

The loader MUST handle:
- UTF-8 encoded YAML files
- Multi-line strings using YAML `>` syntax

### PRF-003: Experience Entries

Each experience entry MUST contain:
- `company`: Company name (string)
- `role`: Job title (string)
- `start`: Start date (string, format: "Month Year" or year number)
- `end`: End date (string, "Present" or "Month Year" or year number)

Each experience entry MAY contain:
- `location`: Work location
- `description`: Role description
- `achievements`: Array of achievement strings
- `technologies`: Array of technology names
- `previous_role`: Object for promotion history within same company

### PRF-004: Date Handling

The `parseDate()` function SHALL:
- Handle string dates in "Month Year" format (e.g., "January 2024")
- Handle year-only numbers (e.g., 2024)
- Treat "Present" as current date
- Return JavaScript Date objects

The `calculateDuration()` function SHALL:
- Calculate duration between two dates
- Return human-readable format: "X yr Y mo" or "X yr" or "Y mo"

The `formatDateRange()` function SHALL:
- Format start and end dates as "Start - End"
- Preserve original date format in output

### PRF-005: Community Entries

Each community entry MUST contain:
- `name`: Organisation/meetup name
- `role`: Position held
- `description`: Description of involvement
- `active`: Boolean indicating current activity

Each community entry MAY contain:
- `url`: Link to organisation
- `status`: Current status text (e.g., "Handed Over", "Retired")

### PRF-006: Project Entries

Each project entry MUST contain:
- `name`: Project name
- `description`: Project description

Each project entry MAY contain:
- `url`: Project URL
- `technologies`: Array of technology names

## Scenarios

### SCN-PRF-001: Load Valid Profile

**Given** a valid `profile.yaml` file exists at project root
**When** `loadProfile()` is called during build
**Then** it SHALL return a complete Profile object
**And** all required fields SHALL be populated
**And** TypeScript types SHALL be satisfied

### SCN-PRF-002: Parse Experience Timeline

**Given** profile data with multiple experience entries
**When** the data is loaded
**Then** experiences SHALL maintain array order from YAML
**And** each experience SHALL have calculated duration available
**And** date ranges SHALL be formatted consistently

### SCN-PRF-003: Handle Date Formats

**Given** dates in various formats ("January 2024", 2024, "Present")
**When** `parseDate()` is called
**Then** it SHALL return valid Date objects
**And** "Present" SHALL resolve to current date

### SCN-PRF-004: Company Logo Resolution

**Given** an experience entry with a company name
**When** `getCompanyLogo()` is called
**Then** it SHALL return the logo URL if mapped
**Or** return null if not mapped

**Given** a company without a logo mapping
**When** `getCompanyInitials()` is called
**Then** it SHALL return 1-2 character initials
**And** handle special characters and multi-word names

## Data Validation

The profile data SHOULD be validated at build time for:
- Required field presence
- Date format consistency
- URL validity
- Array structure integrity
