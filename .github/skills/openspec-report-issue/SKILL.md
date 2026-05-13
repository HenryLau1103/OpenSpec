---
name: openspec-report-issue
description: Report a new bug or correction as a tracked issue. Creates issue.md with structured report and optional tasks.md for multi-step fixes. Stores in openspec/issues/.
license: MIT
compatibility: Requires openspec issue workflow.
metadata:
  author: openspec
  version: "1.0"
---

Report a bug or correction as a tracked issue.

I'll create an issue record with:
- issue.md (what's wrong, reproduction steps, impact)
- tasks.md (fix steps — only if multi-step)

When the fix is implemented, run `/opsx:close-issue` to document and archive.

---

**Input**: Issue name (kebab-case) OR a description of the bug/correction.

**Steps**

1. **If no clear input provided, ask what's wrong**

   Use the **AskUserQuestion tool** (open-ended, no preset options) to ask:
   > "What issue do you want to report? Describe what's broken or incorrect."

   From their description, derive a specific kebab-case name (e.g., "login button not working" → `login-button-not-working`, NOT `bug-fix-1`).

   **IMPORTANT**: Do NOT proceed without understanding the issue.

2. **Determine issue type and severity**

   Based on the description, infer:
   - **type**: `bug` (unexpected behavior), `correction` (wrong text/value/logic), `regression` (worked before, broken now), `ui-glitch` (visual/layout issue)
   - **severity**: `low` (minor, cosmetic), `medium` (functionality affected), `high` (blocking or data integrity)

   If severity is unclear, use **AskUserQuestion tool** with choices: `low`, `medium`, `high`.

3. **Create the issue directory and metadata**

   ```bash
   mkdir -p openspec/issues/<name>
   ```

   Create `openspec/issues/<name>/.openspec.yaml`:
   ```yaml
   type: <type>
   severity: <severity>
   created: <YYYY-MM-DD>
   ```

4. **Create issue.md**

   Create `openspec/issues/<name>/issue.md` using this structure:

   ```markdown
   ## 問題描述

   [clear description of what's broken or incorrect]

   ## 重現步驟

   1. [step 1]
   2. [step 2]

   ## 預期行為

   [what should happen]

   ## 實際行為

   [what actually happens]

   ## 影響評估

   - **類型**: <type>
   - **嚴重程度**: <severity>
   - **影響範圍**: [affected features or user flows]

   ## 相關位置

   - [relevant files, components, or modules]
   ```

   Fill in all sections based on what the user described. If reproduction steps are unknown, write "待確認". Do NOT leave sections blank.

5. **Decide whether to create tasks.md**

   - **Skip tasks.md** if: fix is obvious and single-step (e.g., one CSS rule, one typo, one config value)
   - **Create tasks.md** if: fix requires multiple steps, spans multiple files, or needs investigation first

   If creating tasks.md, write `openspec/issues/<name>/tasks.md`:

   ```markdown
   ## Fix Tasks

   - [ ] [investigation/diagnostic step, if needed]
   - [ ] [primary fix step]
   - [ ] [verification step]
   ```

   Keep it minimal — issues are not feature work. Avoid over-engineering the task list.

6. **Show summary**

   Display:
   - Issue name and path (`openspec/issues/<name>/`)
   - Type and severity
   - Whether tasks.md was created
   - Next step prompt: "Implement the fix, then run `/opsx:close-issue` to document and archive."

**Guardrails**
- Keep issue.md factual — describe symptoms and location, not solutions
- Do not implement the fix in this step — that comes after
- Use specific, descriptive kebab-case names, not generic ones like `bug-fix-1`
- If an issue with that name already exists, ask whether to continue it or create a new one
- Verify issue.md exists after writing before showing the summary
