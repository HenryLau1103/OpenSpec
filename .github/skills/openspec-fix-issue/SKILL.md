---
name: openspec-fix-issue
description: Composite skill for the full issue lifecycle in one session. Orchestrates openspec-report-issue → fix → openspec-close-issue. Use when handling a bug or correction start-to-finish.
license: MIT
compatibility: Requires openspec issue workflow.
metadata:
  author: openspec
  version: "1.0"
---

Run the full issue lifecycle in one session: report → fix → close.

This skill **orchestrates** `openspec-report-issue` and `openspec-close-issue`.
It does not duplicate their logic — it delegates to them via the Skill tool.

---

**When to use this vs. the individual skills:**

| Situation | Recommended skill |
|-----------|-------------------|
| Handle a bug start-to-finish now | `openspec-fix-issue` (this skill) |
| Log an issue to fix later | `openspec-report-issue` |
| Close an already-reported issue | `openspec-close-issue` |

---

**Steps**

1. **Report the issue**

   Use the **Skill tool** to invoke `openspec-report-issue`.

   Pass along the issue name or description the user provided as context. Wait for the skill to complete before proceeding.

   After completion, note:
   - The issue name (e.g., `login-button-not-working`)
   - Whether `tasks.md` was created (multi-step) or not (single-step)

   **If issue.md already exists** (issue was previously reported): skip this step and proceed to Step 2.

2. **Implement the fix**

   Read `openspec/issues/<name>/issue.md` to understand what needs to be fixed.

   **If `tasks.md` exists** (multi-step fix):
   - Work through each task in order
   - Mark each task complete: `- [ ]` → `- [x]` immediately after completing it
   - Keep changes minimal and scoped to each task
   - Show progress: "Fixed task N/M: <task description>"

   **If no `tasks.md`** (single-step fix):
   - Apply the fix directly based on the issue description in issue.md
   - Keep changes minimal

   **Pause if:**
   - The fix reveals the issue is larger or more complex than reported → stop, inform the user, suggest using `openspec-propose` for a proper change instead
   - The fix is blocked or unclear → report the blocker and ask for guidance before continuing

3. **Close the issue**

   Use the **Skill tool** to invoke `openspec-close-issue`.

   Pass the issue name so it closes the correct issue.

---

**Guardrails**
- Steps 1 and 3 are fully owned by their respective skills — do NOT re-implement report or archive logic here
- Resume at the right step: check what already exists before starting
  - issue.md exists → skip Step 1
  - fix implemented (tasks all `[x]` or code changed) → skip Step 2
- If fix scope grows into a feature, stop and recommend `openspec-propose` — issues are for corrections, not new development
