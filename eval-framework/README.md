# eval-framework

A generic evaluation framework for Claude Code. Define rubrics as YAML configs, invoke a universal judge agent to evaluate content or behavior against criteria.

## Overview

eval-framework provides a flexible, cost-effective way to validate content and code quality without per-operation overhead. Instead of hooks that run on every edit, evaluations are triggered on-demand via commands or proactively by the judge agent when quality review is needed.

**Key Features:**
- **Universal Judge**: Single agent handles all evaluation logic
- **YAML Rubrics**: Define criteria, weights, thresholds in config files
- **Project-Local**: Store rubrics in `.claude/evals/` for your project
- **On-Demand**: No hooks—evaluate when you need to, not on every change
- **Plugin Integration**: Other plugins can invoke the judge programmatically

## Quick Start

### 1. Create a Rubric

```bash
# From existing guidelines
/eval-create brand-voice --from docs/brand/voice.md

# Or interactively
/eval-create code-security
```

### 2. Run an Evaluation

```bash
# Evaluate recent content
/eval-run brand-voice

# Evaluate specific file
/eval-run code-security app/routes/api/auth.ts
```

### 3. Review Results

The judge provides:
- Overall score with pass/fail status
- Per-criterion breakdown
- Specific violations with locations
- Recommended fixes

## Project Setup

Create a `.claude/evals/` directory in your project:

```
your-project/
├── .claude/
│   └── evals/
│       ├── brand-voice.yaml
│       ├── code-security.yaml
│       └── api-design.yaml
```

## Rubric Format

```yaml
name: brand-voice
version: 1.0.0
description: |
  Evaluates marketing copy for brand voice alignment.

scope:
  type: content
  file_patterns:
    - "*.md"
    - "app/routes/**/*.tsx"

criteria:
  directness:
    weight: 30
    threshold: 80
    description: "Copy should be direct and action-oriented"
    checks:
      - type: absence
        pattern: "\\b(might|could|potentially)\\b"
        message: "Remove hedge words"
      - type: custom
        prompt: "Does this content lead with action verbs?"
        message: "Lead with verbs"
    examples:
      pass: "Start selling today."
      fail: "You might potentially be able to start."

  specificity:
    weight: 25
    threshold: 75
    # ... more criteria

passing:
  min_score: 75
  required_criteria:
    - directness
```

## Check Types

| Type | Use For | Example |
|------|---------|---------|
| `absence` | Content should NOT contain | Hedge words, forbidden patterns |
| `presence` | Content MUST contain | Required sections, elements |
| `pattern` | Content should match format | Naming conventions, structure |
| `custom` | LLM evaluation | Tone, nuance, context-dependent |

## Components

### Commands

- **`/eval-create`** - Create new rubrics from guidelines or interactively
- **`/eval-run`** - Evaluate content against a rubric

### Agents

- **`judge`** - Universal evaluator that scores content against any rubric
- **`rubric-creator`** - Transforms informal criteria into structured rubrics

### Skills

- **`rubric-design`** - How to design effective evaluation rubrics
- **`eval-patterns`** - Common evaluation patterns and integration guidance

### Scripts

- **`validate-rubric.sh`** - Validate rubric YAML structure
- **`discover-rubrics.sh`** - List available rubrics in a project

## Integration

Other plugins can invoke eval-framework programmatically:

```markdown
## In your plugin's agent:

After generating content, invoke the eval-framework judge agent:
- Rubric: brand-voice
- Content: [generated copy]

If score < 75%, revise based on violations.
```

## Example Rubrics

See `skills/rubric-design/examples/` for working examples:
- `brand-voice.yaml` - Marketing copy evaluation
- `code-security.yaml` - Security audit rubric

## Why On-Demand?

Unlike hook-based approaches that run on every edit:
- **Lower cost**: Only evaluate when needed
- **Faster development**: No latency on routine changes
- **Intentional quality gates**: Evaluate at meaningful checkpoints
- **Flexible invocation**: Commands, agents, or programmatic

## License

MIT
