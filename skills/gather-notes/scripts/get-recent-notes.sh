#!/bin/bash
# get-recent-notes.sh — Fetch recent Apple Notes (fast)
#
# Usage: ./get-recent-notes.sh [days]
#   days: number of days to look back (default: 3)
#
# Fetches the 20 most recently modified notes (already sorted by
# modification date) and filters to the requested time window.
# This avoids iterating all 3k+ notes.

DAYS="${1:-3}"

osascript <<'APPLESCRIPT' - "$DAYS"
on run argv
    set dayCount to item 1 of argv as integer
    set cutoffDate to (current date) - (dayCount * days)
    set output to ""
    set noteCount to 0

    tell application "Notes"
        set recentNotes to notes 1 thru 20
        repeat with eachNote in recentNotes
            set modDate to modification date of eachNote
            if modDate < cutoffDate then exit repeat
            set noteCount to noteCount + 1
            set noteName to name of eachNote
            try
                set noteFolder to name of container of eachNote
            on error
                set noteFolder to "(unknown)"
            end try
            set noteBody to plaintext of eachNote
            set createdDate to creation date of eachNote

            set output to output & "========================================" & linefeed
            set output to output & "Note #" & noteCount & linefeed
            set output to output & "Title:    " & noteName & linefeed
            set output to output & "Folder:   " & noteFolder & linefeed
            set output to output & "Created:  " & (createdDate as string) & linefeed
            set output to output & "Modified: " & (modDate as string) & linefeed
            set output to output & "----------------------------------------" & linefeed
            set output to output & noteBody & linefeed
            set output to output & linefeed
        end repeat
    end tell

    if noteCount = 0 then
        return "No notes modified in the last " & dayCount & " day(s)."
    else
        return "Found " & noteCount & " note(s) modified in the last " & dayCount & " day(s):" & linefeed & linefeed & output
    end if
end run
APPLESCRIPT
