# km-notion

Notion-specific knowledge management patterns extending the [knowledge-manager](../knowledge-manager) plugin. Implements SECI phases, PARA organization, CODE workflow, and Notion-native architecture patterns.

## Overview

km-notion bridges theoretical knowledge management frameworks with Notion's practical features:

- **SECI Model** → Notion collaboration, pages, databases, toggles
- **PARA Method** → Database architecture for Projects, Areas, Resources, Archives
- **CODE Workflow** → Inbox processing, progressive summarization
- **Notion-Native Patterns** → Hub databases, views, synced blocks, relations

## Prerequisites

- **knowledge-manager plugin** installed (provides theoretical foundation)
- Notion workspace access
- **Notion API Integration** (see setup below)
- Understanding of SECI model (load `seci-grai` skill from knowledge-manager if needed)

## Notion API Setup

This plugin includes the official Notion MCP server for direct workspace manipulation. Authentication is handled via OAuth - no manual token setup required.

### First-Time Setup

1. When the plugin loads, Claude Code will prompt you to approve the Notion MCP server
2. Click "Approve" to enable the server
3. You'll be redirected to Notion to authorize access
4. Grant access to the workspaces you want to manage
5. Done! The OAuth token is managed automatically

### Available Notion Tools

Once configured, you'll have access to:

| Tool | Purpose |
|------|---------|
| `search` | Find pages and databases |
| `query-data-source` | Query databases with filters |
| `retrieve-a-page` | Read page content |
| `create-a-page` | Create new pages |
| `update-a-page` | Modify existing pages |
| `append-block-children` | Add content to pages |
| `retrieve-a-data-source` | Get database schema |
| `create-a-data-source` | Create new databases |

## Skills

### Notion Knowledge Patterns (`notion-knowledge`)

**Triggers:** "Notion knowledge management", "SECI in Notion", "documenting in Notion", "organizing knowledge in Notion", "Notion database architecture", "PARA in Notion", "second brain Notion", "Notion templates for knowledge"

Comprehensive skill covering:
- SECI phases implemented with Notion features
- PARA organization using Notion databases
- CODE workflow with Notion inbox patterns
- Notion-native database architecture

**Resources:**
- Core SKILL.md (~3,500 words)
- `references/para-implementation.md` - Complete PARA setup in Notion
- `references/database-patterns.md` - Advanced database architectures
- `references/templates.md` - Ready-to-use Notion templates

## Agents

### notion-externalizer

Specialized in converting tacit knowledge into well-structured Notion content.

**Use when:**
- Converting informal notes into formal Notion pages
- Structuring unorganized information into databases
- Transforming meeting notes into actionable Resources
- Creating Notion templates from described patterns
- Documenting expertise you haven't written down

**Capabilities:**
- Analyze source material type and audience
- Apply progressive formalization
- Select appropriate Notion structure
- Design database properties
- Create templates following PARA

## Commands

### `/notion:externalize <file-or-content> [--type concept|process|database|template]`

Convert raw content into well-structured Notion-ready markdown.

**Examples:**
```bash
/notion:externalize meeting-notes.txt
# → Creates meeting-notes.notion.md with structured content

/notion:externalize rough-ideas.md --type concept
# → Creates rough-ideas.notion.md formatted as concept documentation

/notion:externalize "Our users are merchants who sell vouchers..."
# → Creates structured content from inline description
```

### `/notion:synthesize <file1> <file2> [...] [--output synthesis.md]`

Combine multiple knowledge sources into a unified synthesis document.

**Examples:**
```bash
/notion:synthesize docs/auth-*.md --output docs/auth-synthesis.md
# → Synthesizes all auth-related docs into unified view

/notion:synthesize meeting-notes.md research.md competitor-analysis.md
# → Creates synthesis combining three sources

/notion:synthesize "docs/product-direction/**/*.md"
# → Synthesizes entire product direction folder
```

## Quick Reference

### SECI → Notion Mapping

| SECI Phase | Notion Feature | Purpose |
|------------|----------------|---------|
| **Socialization** | Real-time collab, comments, @mentions | Share tacit knowledge through experience |
| **Externalization** | Page templates, database properties | Convert tacit → explicit |
| **Combination** | Relations, rollups, linked views | Synthesize explicit knowledge |
| **Internalization** | Toggle blocks, practice checklists | Convert explicit → embodied |

### PARA → Notion Databases

| PARA | Database Purpose |
|------|------------------|
| **Projects** | Active outcomes with deadlines |
| **Areas** | Ongoing responsibilities |
| **Resources** | Reference material |
| **Archives** | Inactive items |

### Database Property Quick Reference

```
Essential properties for knowledge databases:
- Name (title)
- Status (select): Draft → Review → Published
- Type (select): Concept | Process | Reference | Template
- Topics (multi-select)
- Related (relation → self)
- SECI Phase (select): S | E | C | I
- Owner (person)
```

## Installation

### With knowledge-manager

This plugin extends knowledge-manager. Install both:

```bash
# Install knowledge-manager first
cc --plugin-dir ~/.claude/plugins/knowledge-manager

# Then install km-notion
cc --plugin-dir /path/to/km-notion
```

Or add to your Claude Code settings for automatic loading.

## Usage Examples

### Documenting a Process

```
"I know how our deployment works but we've never documented it"
→ Triggers notion-externalizer agent
→ Guides through externalization process
→ Creates Notion-ready documentation
```

### Building a Knowledge Base

```
"Help me set up a PARA system in Notion"
→ Triggers notion-knowledge skill
→ Provides database schemas
→ Suggests views and relations
```

### Synthesizing Documentation

```
/notion:synthesize docs/product/*.md
→ Reads all product docs
→ Identifies themes and gaps
→ Creates integrated synthesis document
```

### Converting Meeting Notes

```
/notion:externalize meeting-notes.txt --type process
→ Transforms raw notes
→ Structures as actionable documentation
→ Suggests PARA placement
```

## Relationship to knowledge-manager

| knowledge-manager | km-notion |
|-------------------|-----------|
| SECI theory | Notion implementation |
| Ba contexts | Notion collaboration features |
| Knowledge assets | PARA organization |
| Phase transitions | CODE workflow |
| Generic patterns | Notion-specific templates |

Use knowledge-manager skills for "why" and km-notion skills for "how in Notion."

## Templates Included

The `references/templates.md` file provides ready-to-use templates:

- **Quick Capture**: Inbox items, meeting notes, concept capture
- **SECI Phase**: Exploration pages, documentation, synthesis, practice exercises
- **PARA**: Project briefs, area overviews
- **CODE Workflow**: Weekly review checklists, distillation templates
- **Integration**: Combined knowledge-manager + km-notion session templates

## License

MIT

## Author

Christopher Rock (chris@tilde.technology)

---

**Note:** This plugin requires the knowledge-manager plugin for theoretical foundations. For tool-agnostic knowledge management concepts, consult the knowledge-manager skills first.
