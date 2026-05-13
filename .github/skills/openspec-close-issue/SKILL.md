---
name: openspec-close-issue
description: Close and archive a resolved issue. Reads git diff to generate fix.md (root cause, changes made, verification). Syncs specs if behavior was misspecified. Moves to openspec/issues/archive/.
license: MIT
compatibility: Requires openspec issue workflow.
metadata:
  author: openspec
  version: "1.0"
---

Close a resolved issue — generate fix documentation and archive.

**Input**: Optionally specify an issue name. If omitted, infer from context or prompt for selection.

**Steps**

1. **Select the issue**

   If a name is provided, use it. Otherwise:
   ```bash
   ls openspec/issues/
   ```
   Exclude `archive/`. If only one open issue exists, auto-select it. If multiple, use **AskUserQuestion tool** to let the user select.

   Always announce: "Closing issue: `<name>`"

2. **Read issue context**

   Read `openspec/issues/<name>/issue.md` to understand:
   - What was reported as broken
   - Expected vs actual behavior
   - Affected locations and severity

3. **Understand what was fixed**

   Run git diff to discover actual changes:
   ```bash
   git diff HEAD~1 --stat
   git diff HEAD~1
   ```

   If no recent commit (changes are staged or unstaged):
   ```bash
   git diff --cached --stat
   git diff --stat
   ```

   If the diff is empty or ambiguous, use **AskUserQuestion tool** to ask:
   > "What did you change to fix this issue? Describe the files changed and what was done."

4. **Generate fix.md**

   Create `openspec/issues/<name>/fix.md` based on issue.md + actual git diff:

   ```markdown
   ## 根本原因

   [why this happened — explain the underlying cause, not just what was changed]

   ## 修復內容

   | 檔案 / 元件 | 變更說明 |
   |------------|---------|
   | [path]     | [what changed and why it fixes the issue] |

   ## 驗證方式

   [specific steps or criteria to confirm the fix works]

   ## Spec 影響

   [無 spec 需更新 / or: list affected openspec/specs/<capability>/spec.md files]
   ```

   Write factually based on the actual diff. Do NOT speculate about changes not present in the diff.

5. **Assess spec impact**

   Check: does this fix reveal that a spec was **wrong** (incorrect requirement) or **missing** (undocumented expected behavior)?

   - **No spec impact**: write "無 spec 需更新" in the Spec 影響 section
   - **Spec impact found**: list the affected `openspec/specs/<capability>/spec.md` files in fix.md
     - Offer to update them using **AskUserQuestion tool**: "Update affected specs now?"
     - If yes: make the targeted spec updates before archiving
     - If no: note "Spec update deferred" in fix.md

6. **Archive the issue**

   ```bash
   mkdir -p openspec/issues/archive
   mv openspec/issues/<name> openspec/issues/archive/<YYYY-MM-DD>-<name>
   ```

   Use current date for `YYYY-MM-DD`.

7. **Show summary**

   ```
   ## Issue Closed

   **Issue:** <name>
   **Type:** <type> | **Severity:** <severity>
   **Archived to:** openspec/issues/archive/YYYY-MM-DD-<name>/
   **Specs:** ✓ Updated / No update needed / Update deferred

   Root cause: [one-line summary from fix.md]
   ```

**Guardrails**
- Always read issue.md before generating fix.md — the fix explanation must connect back to the reported symptoms
- Generate fix.md from actual code changes (git diff), not assumptions
- If git diff is empty and user cannot describe changes, write a minimal fix.md template and note it needs completion — do not block the archive
- Do NOT re-implement the fix here — this skill only documents and archives what was already fixed
- Preserve .openspec.yaml when archiving (it moves with the directory)
- If tasks.md exists with incomplete tasks, warn the user before archiving and confirm via AskUserQuestion
