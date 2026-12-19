---
name: add-weight
description: Log a body-weight reading to the user's weight log in the knowledge hub (/root/hub), not Obsidian. Use when the user says "add my weight for today", "log my weight", "I weighed X", or gives a weigh-in for any date.
---

# Add weight to the weight log

The log is `/root/hub/Projects/Fitness/Weight Log.md` in the user's self-hosted knowledge hub: a markdown table with the columns `Date | Time (PST) | Weight (lb) | Notes`. Edit the file directly; the hub picks up the change and syncs it to the user's devices. Don't write to the old Obsidian copy (`/root/obsidian-vault/...`); the user no longer uses it for this.

## Steps

1. Read the file first. Keep everything else in it as it is (the profile list at the top, anything the user added).
2. Work out each entry:
   - **Date:** `YYYY-MM-DD`. "Today" means the current date in America/Los_Angeles and "yesterday" means the day before it. Work these out from the current date, not by guessing.
   - **Time:** `7:00 AM` unless the user gives another time (they weigh in every morning at 7).
   - **Weight:** in pounds, with one decimal place (for example 131.7). Speech-to-text may spell numbers out ("one thirty one point seven" = 131.7).
   - **Notes:** leave empty unless the user gives a note.
3. Insert each row so the table stays in date order, oldest first. If that date already has a row, ask whether to replace it or add a second reading. Don't overwrite it without asking.
4. Keep the table's columns aligned, padded the same way as the existing rows.
5. Reply with a short confirmation: the row(s) you added, and the change from the previous entry (for example "+0.3 lb").

Don't add YAML front matter to this note. The user doesn't want it.
