---
name: knowledge-scan-connections
description: Analyzes combined Slack, Apple Notes, and Google Tasks data to surface cross-source connections, today's most relevant items, and stale/abandoned items. Use after data has been gathered by the knowledge-scan skill.
---

# knowledge-scan-connections

## Overview

This skill takes pre-gathered data from Slack, Apple Notes, and Google Tasks and produces the **Connections & Context** analysis. It identifies topics spanning multiple sources, ranks what matters most right now, and flags stale items.

## Input

This skill expects to receive combined gathered data as context — the output from the three data-gathering subagents (Slack, Apple Notes, Google Tasks). It also accepts an optional **focus area** to weight relevant items higher.

## Instructions

Apply the following analysis to the combined gathered data. If a focus area was provided, weight items related to that focus area higher in relevance.

Output your results under this header:

```
## Knowledge Scan: Connections & Context
```

### Step 1: Active Threads

Review all gathered notes, messages, and tasks. Identify topics or projects that appear across multiple sources. Group related items together regardless of source.

Format each as:

```
- **[Topic Name]**
  - [Slack] relevant message/thread summary
  - [Notes] relevant note content
  - [Tasks] related open tasks
```

Only include source lines where that source has relevant data for the topic.

### Step 2: Today's Context

Based on what is due today, what was discussed recently, and what notes were recently edited — determine what is most relevant right now.

Rank by:
1. Tasks due today or overdue
2. Active Slack conversations from today/yesterday
3. Notes modified today/yesterday
4. Items matching the focus area (if provided)

### Step 3: Stale Items

Identify things that appear abandoned or forgotten:
- Tasks with no activity and past due
- Notes referenced in Slack but not updated
- TODOs mentioned in messages but not in Google Tasks

### Output

Present all three subsections (Active Threads, Today's Context, Stale Items) under the single `## Knowledge Scan: Connections & Context` header. If a subsection has no results, note "None identified."
