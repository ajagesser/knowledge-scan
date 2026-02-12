---
name: gather-notes
description: Gathers Notes created or modified in the last 3 working days, reads their content, and extracts TODOs, decisions, project references, and ideas. Use when you need to collect recent Notes activity for analysis.
---

# gather-notes

## Overview

Collects Notes modified in the last 3 working days, reads their full content, and returns a structured summary with extracted items via Notes MCP.

## Instructions

Follow these steps exactly:

1. Use the `list_notes` tool to get all available notes (limit: 50).

2. Parse the `modification_date` from results. Filter to notes modified within the last 3 working days from today.

3. For each recent note (up to 20), use `get_note_content` to retrieve its full content. Launch these calls in parallel where possible.

4. When reading note content, look for:
   - TODO items (checkboxes, action items, lines starting with TODO)
   - Decisions documented
   - Project references or people mentioned
   - Meeting notes
   - Ideas or brainstorms

## Output Format

Return the results in this exact structure:

```
## Notes Data (Last 3 Working Days)

### Notes Modified Recently
For each note:
- **[Note Name]** (modified: [date])
  - Key content summary (preserve TODOs, decisions, important details)
  - Action items or tasks mentioned
  - Project references or people mentioned

### Extracted Items
- TODOs found in notes: [list]
- Decisions documented: [list]
- Ideas/brainstorms: [list]
- Meeting notes summaries: [list if any]
```

If a note cannot be read, log the error and continue with others.

## Additional Resources

- For a standalone bash script that fetches Apple Notes via osascript, see [scripts/get-recent-notes.sh](scripts/get-recent-notes.sh). Run with `bash scripts/get-recent-notes.sh [days]` from the skill directory.
