# Knowledge Manager

A foundational knowledge management plugin for Claude Code that embodies the SECI/GRAI models for AI-human knowledge collaboration. This plugin provides the theoretical and methodological foundation that tool-specific plugins can extend.

## Overview

Knowledge Manager helps you work more effectively with knowledge by:

1. **Understanding knowledge creation cycles** - The SECI model (Socialization, Externalization, Combination, Internalization) describes how knowledge transforms between tacit and explicit forms
2. **Leveraging AI-human collaboration** - The GRAI framework extends SECI for generative AI contexts with 8 interaction fields
3. **Creating enabling contexts** - Ba provides the right environment for each type of knowledge work
4. **Building knowledge assets** - Four types of assets that organizations can cultivate and maintain

## Skills

### 1. SECI-GRAI Knowledge Creation (`seci-grai`)

**Triggers:** "SECI model", "knowledge creation cycle", "tacit vs explicit", "knowledge conversion", "GRAI framework", "human-AI knowledge collaboration"

The core theoretical foundation covering:
- Four SECI phases and their indicators
- Knowledge spiral dynamics
- GRAI's 8 human-AI interaction fields
- Phase identification and transition guidance

**Resources:**
- Core SKILL.md (~2,000 words)
- `references/seci-deep-dive.md` - Complete academic foundations
- `references/grai-framework.md` - AI extension details
- `references/phase-transitions.md` - Transition techniques
- `examples/phase-identification-examples.md` - Real-world scenarios

### 2. Ba Contexts (`ba-contexts`)

**Triggers:** "Ba", "knowledge sharing context", "enabling context", "originating/dialoguing/systemizing/exercising ba"

Enabling environments for knowledge creation:
- Four Ba types mapped to SECI phases
- Creating Ba in AI collaboration
- Ba selection and design
- Virtual/remote Ba adaptations

**Resources:**
- Core SKILL.md (~1,500 words)
- `references/ba-detailed.md` - Complete Ba theory

### 3. Knowledge Assets (`knowledge-assets`)

**Triggers:** "knowledge assets", "capturing knowledge", "organizational memory", "experiential/conceptual/systemic/routine knowledge"

Types of knowledge artifacts:
- Four asset types and their characteristics
- Asset lifecycle (creation, maintenance, deprecation)
- Portfolio balance
- Cultivation strategies

**Resources:**
- Core SKILL.md (~1,500 words)
- `references/asset-cultivation.md` - Detailed cultivation strategies

### 4. Extension Interface (`extension-interface`)

**Triggers:** "extend knowledge-manager", "create knowledge management plugin for [tool]", "implement SECI for [tool]"

Patterns for building tool-specific extensions:
- Extension philosophy and composition model
- Required and optional components
- Naming conventions
- Implementation patterns

**Resources:**
- Core SKILL.md (~1,200 words)
- `references/extension-patterns.md` - Implementation patterns
- `examples/hypothetical-notion-extension.md` - Complete example

## Agents

### knowledge-phase-advisor

Identifies the current SECI phase and provides phase-appropriate guidance.

**Use when:**
- Working with documentation or specifications
- Unsure which phase of knowledge work you're in
- Need recommendations for the right approach
- Stuck on a knowledge task

**Capabilities:**
- Analyze knowledge context
- Identify active SECI phase
- Assess GRAI interaction field
- Recommend appropriate Ba context
- Suggest phase-appropriate techniques

### knowledge-synthesizer

Facilitates movement through knowledge creation cycles.

**Use when:**
- Need to externalize tacit knowledge
- Synthesizing multiple sources
- Creating learning materials
- Preparing knowledge for sharing

**Capabilities:**
- Guide phase transitions
- Create appropriate artifacts
- Generate practice exercises
- Prepare knowledge transfer materials

## Commands

### `/km:assess <file-or-topic>`

Analyze a knowledge artifact to identify its place in the creation cycle.

**Output includes:**
- Current SECI phase identification
- Knowledge asset type classification
- Quality assessment
- Recommended next steps
- Appropriate Ba context

**Example:**
```
/km:assess docs/product-direction/campaigns.md
```

## Installation

### Local Installation

The plugin is located at `~/.claude/plugins/knowledge-manager/`.

To use it:

```bash
# Direct plugin directory flag
cc --plugin-dir ~/.claude/plugins/knowledge-manager

# Or add to your Claude Code settings
```

## Usage Examples

### Understanding Your Current Phase

```
"What SECI phase is my product spec work?"
→ Triggers seci-grai skill + knowledge-phase-advisor agent
```

### Externalizing Tacit Knowledge

```
"I understand how the auth system works but can't document it well"
→ Triggers knowledge-synthesizer agent for Externalization help
```

### Synthesizing Documentation

```
"Combine these three architecture docs into a unified guide"
→ Triggers knowledge-synthesizer agent for Combination work
```

### Assessing Knowledge Artifacts

```
/km:assess docs/product-direction/business-model.md
→ Phase identification, quality assessment, recommendations
```

## Extension Model

Knowledge Manager is designed to be extended by tool-specific plugins:

```
knowledge-manager (this plugin)
    │
    ├── km-notion      (Notion-specific patterns)
    ├── km-obsidian    (Obsidian-specific patterns)
    ├── km-linear      (Linear-specific patterns)
    └── km-[tool]      (Your tool-specific extension)
```

Extensions provide:
- Tool-specific SECI implementations
- Platform-native workflows
- Integration with tool APIs
- Concrete templates and automation

See the `extension-interface` skill for complete guidance on building extensions.

## Theoretical Background

### SECI Model (Nonaka & Takeuchi, 1995)

Knowledge creation occurs through four conversion modes:

| Mode | From → To | Example |
|------|-----------|---------|
| **S**ocialization | Tacit → Tacit | Pair programming, mentoring |
| **E**xternalization | Tacit → Explicit | Writing specs, documenting |
| **C**ombination | Explicit → Explicit | Synthesizing docs, building wikis |
| **I**nternalization | Explicit → Tacit | Learning by doing, practicing |

### GRAI Framework (Böhm & Durst, 2024)

Extends SECI for AI contexts with 8 interaction fields:

| Phase | Human → Machine | Machine → Human |
|-------|-----------------|-----------------|
| S | Iterative prompting | Explaining, demonstrating |
| E | Context enhancement | Structuring knowledge |
| C | Creative pattern mixing | Synthesis generation |
| I | Pattern observation | Learning support |

### Ba (Nonaka & Konno, 1998)

Enabling contexts for knowledge creation:

| Ba Type | Purpose | Example |
|---------|---------|---------|
| Originating | Shared experience | Coffee chats, exploration |
| Dialoguing | Articulation | Documentation sessions |
| Systemizing | Integration | Knowledge base building |
| Exercising | Practice | Labs, sandboxes |

## Content Summary

- **4 Skills** totaling ~6,200 words in core SKILL.md files
- **~12,000 words** in reference documentation
- **2 Agents** for phase analysis and synthesis facilitation
- **1 Command** for artifact assessment
- **Complete examples** including hypothetical extension

## License

MIT

## Author

Christopher Rock (chris@tilde.technology)

---

**Note:** This plugin provides the theoretical foundation for knowledge management. For tool-specific implementations, create extension plugins following the patterns in the `extension-interface` skill.
