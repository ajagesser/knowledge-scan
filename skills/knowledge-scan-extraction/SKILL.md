---
name: knowledge-scan-extraction
description: Analyzes combined Slack, Apple Notes, and Google Tasks data to extract decisions, lessons learned, insights, and preservation suggestions. Use after data has been gathered by the knowledge-scan skill.
---

# knowledge-scan-extraction

## Overview

This skill takes pre-gathered data from Slack, Apple Notes, and Google Tasks and produces the **Decisions, Lessons & Insights** analysis. It identifies knowledge worth preserving long-term.

## Input

This skill expects to receive combined gathered data as context — the output from the three data-gathering subagents (Slack, Apple Notes, Google Tasks). It also accepts an optional **focus area** to weight relevant items higher.

## Instructions

Scan all sources for knowledge worth preserving long-term. Output your results under this header:

```
## Knowledge Extraction: Decisions, Lessons & Insights
```

### Step 1: Decisions Made

Identify decisions documented in Slack messages or notes. Format each as:

```
- **Decision**: [what was decided]
- **Context**: [where/when, who was involved]
- **Source**: [Slack channel / Notes name]
```

### Step 2: Lessons Learned

Find retrospective observations, post-mortems, or "we should remember this" moments. Format each as:

```
- **Lesson**: [the insight]
- **Context**: [what prompted it]
```

### Step 3: Insights & Ideas

Surface interesting ideas, brainstorms, or observations that could be valuable later. Format each as:

```
- **Insight**: [the idea]
- **Source**: [where it came from]
- **Related to**: [connected project/topic]
```

### Step 4: Preservation Suggestions

For each extracted item above, suggest whether it should be:
- Added to a dedicated "Decisions Log" note
- Added to a project-specific note
- Left as-is (already well-documented)

### Output

Present all four subsections under the single `## Knowledge Extraction: Decisions, Lessons & Insights` header. If a subsection has no results, note "None identified."
