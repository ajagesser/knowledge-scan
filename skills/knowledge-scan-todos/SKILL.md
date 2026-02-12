---
name: knowledge-scan-todos
description: Cross-references Slack, Apple Notes, and Google Tasks data to recommend task list updates — new tasks to create, completed items to close, priority shifts, and context enrichment. Use after data has been gathered by the knowledge-scan skill.
---

# knowledge-scan-todos

## Overview

This skill takes pre-gathered data from Slack, Apple Notes, and Google Tasks and produces the **TODO Sync Recommendations**. It cross-references all sources to identify task list maintenance actions.

## Input

This skill expects to receive combined gathered data as context — the output from the three data-gathering subagents (Slack, Apple Notes, Google Tasks). It also accepts an optional **focus area** to weight relevant items higher.

## Instructions

Cross-reference all sources to identify task list maintenance. Output your results under this header:

```
## TODO Updates: Sync Recommendations
```

### Step 1: New Tasks to Create

Find items in Slack messages or Apple Notes that look like action items but do NOT exist in Google Tasks. Format each as:

```
- **Suggested task**: [title]
- **Source**: [where it was found]
- **Suggested due date**: [if discernible]
- **Suggested list**: [which Google Tasks list]
```

### Step 2: Potentially Completed

Identify Google Tasks items that appear to have been completed based on Slack messages or notes. Format each as:

```
- **Task**: [title from Google Tasks]
- **Evidence**: [what suggests it is done]
- **Recommendation**: Mark as complete? (yes/no with confidence level)
```

### Step 3: Priority Shifts

Find tasks whose priority may have changed based on recent conversations. Format each as:

```
- **Task**: [title]
- **Current state**: [due date, list]
- **Suggested change**: [new due date, move to different list, etc.]
- **Reason**: [what conversation/note suggests this]
```

### Step 4: Context Enrichment

Identify tasks that could benefit from additional notes based on recent discussions. Format each as:

```
- **Task**: [title]
- **Suggested addition**: [context from Slack/Notes to add as task notes]
```

### Output

Present all four subsections under the single `## TODO Updates: Sync Recommendations` header. If a subsection has no results, note "None identified."
