---
name: eval-run
description: Evaluate content or behavior against a rubric using the judge agent
argument-hint: "<rubric-name> [content-to-evaluate]"
allowed-tools: ["Read", "Glob", "Grep", "Task"]
---

Run an evaluation against a specified rubric by invoking the judge agent.

## Usage

The user provides:
1. **Rubric name** (required): Name of rubric in `.claude/evals/` or full path
2. **Content** (optional): Content to evaluate, or uses context from conversation

## Behavior

1. **Locate rubric**:
   - Search `.claude/evals/[rubric-name].yaml` first
   - Try `.claude/evals/[rubric-name].yml` as fallback
   - Accept full path if provided
   - If not found, list available rubrics

2. **Determine content to evaluate**:
   - If content argument provided, use that
   - If file path provided, read the file
   - If neither, use recent context from conversation (last edited file, recent discussion)

3. **Invoke judge agent**:
   - Pass rubric configuration to judge
   - Pass content for evaluation
   - Judge evaluates against all criteria

4. **Display results**:
   - Overall score and pass/fail status
   - Per-criterion breakdown
   - Specific violations with locations
   - Recommended actions

## Examples

```
/eval-run brand-voice
```
Evaluates recent content against brand-voice rubric.

```
/eval-run brand-voice app/routes/sell-on-vouchline.tsx
```
Evaluates specific file against brand-voice rubric.

```
/eval-run .claude/evals/api-security.yaml src/api/
```
Evaluates directory against rubric at explicit path.

## Output Format

```markdown
## Evaluation Results: [Rubric Name]

**Overall Score:** [XX]/100 [PASS/FAIL]

### Criterion Scores
| Criterion | Score | Threshold | Status |
|-----------|-------|-----------|--------|
| ...       | ...   | ...       | ...    |

### Violations Found
- [Specific issues with locations and fixes]

### Recommended Actions
1. [Action items to improve score]
```

## Listing Available Rubrics

If no rubric name provided or rubric not found:
- Search `.claude/evals/` for available rubrics
- Display list with descriptions
- Suggest `/eval-create` to create new rubric
