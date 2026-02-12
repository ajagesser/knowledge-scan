---
name: gather-tasks
description: Gathers all open/incomplete Google Tasks across all task lists with due dates and notes. Use when you need to collect current Google Tasks data for analysis.
---

# gather-tasks

## Overview

Retrieves all open/incomplete tasks from every Google Tasks list and returns a structured summary with statistics.

## Instructions

Follow these steps exactly:

1. Get all task lists using `google_tasks_get_tasks_by_list`:
   - instructions: "List all available task lists"
   - output_hint: "task list names and IDs"

2. For each task list, retrieve its incomplete tasks using `google_tasks_get_tasks_by_list`:
   - task_list: [list name]
   - instructions: "Get all incomplete tasks from this list"
   - show_completed: "false"
   - output_hint: "task title, due date, notes, and status for all incomplete tasks"

   Launch these calls in parallel for all task lists.

## Output Format

Return the results in this exact structure:

```
## Google Tasks Data

### Open Tasks by List
For each list:
**[List Name]**
- [ ] [Task title] (due: [date or "no due date"]) - [notes if any]

### Summary Statistics
- Total open tasks: [count]
- Overdue tasks: [count and list them]
- Tasks due this week: [count and list them]
- Tasks with no due date: [count]
```

If no task lists exist, note "No Google Tasks lists configured". If a list fetch fails, skip and continue.
