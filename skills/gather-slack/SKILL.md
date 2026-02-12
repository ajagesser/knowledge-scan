---
name: gather-slack
description: Gathers Slack messages from the last 2 working days including messages sent, received, TODOs, decisions, saved items, and key thread contexts. Use when you need to collect recent Slack activity for analysis.
---

# gather-slack

## Overview

Collects relevant Slack messages from the last 2 working days across multiple search dimensions and returns a structured summary.

## Instructions

Follow these steps exactly:

1. Calculate the date 2 working days ago from today in YYYY-MM-DD format.

2. Run these searches using `slack_search_public_and_private`. Launch as many as possible IN PARALLEL:

   **Search A — My messages**:
   - query: `from:<@U03RV7NAG> after:{2_days_ago_date}`
   - sort: "timestamp", sort_dir: "desc", limit: 20

   **Search B — Messages to me**:
   - query: `to:me after:{2_days_ago_date}`
   - sort: "timestamp", sort_dir: "desc", limit: 20

   **Search C — TODOs and action items**:
   - query: `TODO after:{2_days_ago_date}`
   - sort: "timestamp", sort_dir: "desc", limit: 10

   **Search D — Decisions**:
   - query: `decision after:{2_days_ago_date}`
   - sort: "timestamp", sort_dir: "desc", limit: 10

   **Search E — Saved items**:
   - query: `is:saved after:{2_days_ago_date}`
   - sort: "timestamp", sort_dir: "desc", limit: 10

3. For messages that are part of threads, use `slack_read_thread` to get full context for the 5 most relevant threads.

4. Deduplicate messages that appear in multiple searches.

## Output Format

Return the results in this exact structure:

```
## Slack Data (Last 2 Working Days)

### Messages I Sent
- [channel] [date] [summary]

### Messages To Me
- [channel] [from] [date] [summary]

### TODOs/Action Items Found
- [channel] [date] [the TODO or action item]

### Decisions Referenced
- [channel] [date] [the decision]

### Saved Items
- [date] [summary]

### Key Thread Contexts
- [channel] [thread topic] [key points]
```

If a category has no results, note "None found".
