---
name: eval-create
description: Create a new evaluation rubric from natural language description or existing guidelines
argument-hint: "[rubric-name] [--from <file>]"
allowed-tools: ["Read", "Write", "Glob", "Grep", "Task"]
---

Create a new evaluation rubric by invoking the rubric-creator agent.

## Usage

The user may provide:
1. **A rubric name**: Create rubric interactively based on discussion
2. **A source file**: Generate rubric from existing guidelines document
3. **Inline description**: Transform verbal criteria into structured rubric

## Behavior

1. **Parse arguments**:
   - Extract rubric name if provided
   - Check for `--from <file>` flag indicating source document
   - Remaining text is the rubric description/purpose

2. **If source file provided**:
   - Read the source file
   - Use rubric-creator agent to transform into structured rubric
   - Generate rubric YAML based on extracted criteria

3. **If no source file**:
   - Use rubric-creator agent interactively
   - Ask clarifying questions about evaluation criteria
   - Generate rubric based on conversation

4. **Save rubric**:
   - Default location: `.claude/evals/[rubric-name].yaml`
   - Confirm location with user before writing
   - Create `.claude/evals/` directory if needed

## Examples

```
/eval-create brand-voice --from docs/brand/voice.md
```
Creates `brand-voice.yaml` rubric from brand voice guidelines.

```
/eval-create api-security
```
Starts interactive rubric creation for API security evaluation.

```
/eval-create code-review "Check for error handling, logging, and test coverage"
```
Creates rubric from inline description.

## Output

After creation:
- Display rubric summary (criteria, weights, thresholds)
- Show file location
- Suggest running `/eval-run` to test the rubric
