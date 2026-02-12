---
name: knowledge-scan
description: Master orchestrator that runs a full knowledge scan — gathers Slack, Apple Notes, and Google Tasks data, then runs extraction, connections, and TODO sync analysis. Use when you want a complete weekly knowledge scan.
---

# knowledge-scan

## Overview

This is the master orchestrator skill. It runs all six knowledge-scan sub-skills in the correct order across two phases, passing gathered data forward into the analysis phase.

## Instructions

Follow these phases exactly. An optional **focus area** may be provided by the user (e.g. "focus on Project X"). Pass it to the analysis skills if given.

---

### Phase 1: Gather Data (run in parallel)

Launch three data-gathering tasks **simultaneously** using the Task tool with `subagent_type: "general-purpose"`. Each subagent should be given the full instructions from the corresponding skill below.

**Task A — Gather Slack**
Prompt the subagent with:
> Follow the gather-slack skill instructions: search Slack for messages from the last 3 working days using `slack_search_public_and_private`. Run these searches in parallel:
> - Search A: `from:<@U03RV7NAG> after:{3_working_days_ago}` (sort: timestamp, desc, limit: 20)
> - Search B: `to:me after:{3_working_days_ago}` (sort: timestamp, desc, limit: 20)
> - Search C: `TODO after:{3_working_days_ago}` (sort: timestamp, desc, limit: 10)
> - Search D: `decision after:{3_working_days_ago}` (sort: timestamp, desc, limit: 10)
> - Search E: `is:saved after:{3_working_days_ago}` (sort: timestamp, desc, limit: 10)
>
> For the 5 most relevant threaded messages, use `slack_read_thread` to get full context. Deduplicate across searches.
>
> Return results in this structure:
> ## Slack Data (Last 3 Working Days)
> ### Messages I Sent / Messages To Me / TODOs/Action Items Found / Decisions Referenced / Saved Items / Key Thread Contexts

**Task B — Gather Notes**
Prompt the subagent with:
> Follow the gather-notes skill instructions: use `list_notes` (limit: 50), filter to notes modified in the last 3 working days, then use `get_note_content` for each (up to 20, in parallel). Extract TODOs, decisions, project references, meeting notes, ideas.
>
> Return results in this structure:
> ## Apple Notes Data (Last 3 Working Days)
> ### Notes Modified Recently / Extracted Items (TODOs, Decisions, Ideas, Meeting notes)

**Task C — Gather Tasks**
Prompt the subagent with:
> Follow the gather-tasks skill instructions: use `google_tasks_get_tasks_by_list` to list all task lists, then retrieve incomplete tasks from each list in parallel.
>
> Return results in this structure:
> ## Google Tasks Data
> ### Open Tasks by List / Summary Statistics (total open, overdue, due this week, no due date)

Wait for all three tasks to complete. Combine their outputs into a single block of gathered data.

---

### Phase 2: Analyze (run in parallel)

Using the combined gathered data from Phase 1, launch three analysis tasks **simultaneously** using the Task tool with `subagent_type: "general-purpose"`. Pass the full gathered data and the focus area (if any) to each subagent.

**Task D — Knowledge Extraction**
Prompt the subagent with the combined data, then:
> Analyze this data to extract decisions, lessons learned, insights, and preservation suggestions.
>
> Return results under: ## Knowledge Extraction: Decisions, Lessons & Insights
> Subsections: Decisions Made / Lessons Learned / Insights & Ideas / Preservation Suggestions

**Task E — Connections & Context**
Prompt the subagent with the combined data, then:
> Analyze this data to find cross-source connections, rank today's most relevant items, and flag stale/abandoned items.
>
> Return results under: ## Knowledge Scan: Connections & Context
> Subsections: Active Threads / Today's Context / Stale Items

**Task F — TODO Sync**
Prompt the subagent with the combined data, then:
> Cross-reference all sources to recommend task list updates — new tasks to create, completed items to close, priority shifts, and context enrichment.
>
> Return results under: ## TODO Updates: Sync Recommendations
> Subsections: New Tasks to Create / Potentially Completed / Priority Shifts / Context Enrichment

Wait for all three analysis tasks to complete.

---

### Phase 3: Compile Final Report

Combine all outputs into a single report with this structure:

```
# Weekly Knowledge Scan — {today's date}
{focus area if provided, otherwise omit}

---

{Phase 1 outputs: Slack Data, Apple Notes Data, Google Tasks Data}

---

{Phase 2 outputs: Knowledge Extraction, Connections & Context, TODO Sync Recommendations}

---

## Next Actions
Summarize the top 5 most actionable items across all analyses, ranked by urgency.
```

Present the full report to the user.
