# OpenSpec (HenryLau1103 Edition)

A customized [OpenSpec](https://github.com/Fission-AI/OpenSpec) skill set for GitHub Copilot, extended with an **Issue & Bug tracking workflow** on top of the standard feature-change workflow.

## What's included

### Standard skills (from Fission-AI/OpenSpec)
| Skill | Command | Description |
|-------|---------|-------------|
| `openspec-propose` | `/opsx:propose` | Propose a new feature change with all artifacts |
| `openspec-explore` | `/opsx:explore` | Thinking-partner mode — explore ideas before committing |
| `openspec-apply-change` | `/opsx:apply` | Implement tasks from a change |
| `openspec-archive-change` | `/opsx:archive` | Archive a completed change |

### Custom skills — Issue lifecycle
| Skill | Command | Description |
|-------|---------|-------------|
| `openspec-report-issue` | `/opsx:report-issue` | Log a bug/correction as a tracked issue |
| `openspec-close-issue` | `/opsx:close-issue` | Generate fix.md from git diff and archive |
| `openspec-fix-issue` | `/opsx:fix-issue` | Full lifecycle in one session (report → fix → close) |

## Workflow overview

```
Feature work:
  /opsx:explore  →  /opsx:propose  →  /opsx:apply  →  /opsx:archive
  openspec/changes/<name>/                             openspec/changes/archive/

Bug / correction:
  /opsx:report-issue  →  [fix code]  →  /opsx:close-issue
  openspec/issues/<name>/                openspec/issues/archive/

  Or combined:  /opsx:fix-issue  (orchestrates the two steps above)
```

## Install

### One-line install (GitHub Copilot)

```bash
curl -fsSL https://raw.githubusercontent.com/HenryLau1103/OpenSpec/main/install.sh | bash
```

This copies skills and prompts into `.github/skills/` and `.github/prompts/` of your current project.

### Manual install

```bash
# In your project root:
git clone https://github.com/HenryLau1103/OpenSpec /tmp/openspec-skills
cp -r /tmp/openspec-skills/.github/skills/* .github/skills/
cp -r /tmp/openspec-skills/.github/prompts/* .github/prompts/
rm -rf /tmp/openspec-skills
```

### Update

Re-run the one-line install. It overwrites existing files with the latest versions.

## Directory structure after install

```
your-project/
└── .github/
    ├── skills/
    │   ├── openspec-apply-change/SKILL.md
    │   ├── openspec-archive-change/SKILL.md
    │   ├── openspec-explore/SKILL.md
    │   ├── openspec-propose/SKILL.md
    │   ├── openspec-report-issue/SKILL.md   ← custom
    │   ├── openspec-close-issue/SKILL.md    ← custom
    │   └── openspec-fix-issue/SKILL.md      ← custom
    └── prompts/
        ├── opsx-apply.prompt.md
        ├── opsx-archive.prompt.md
        ├── opsx-explore.prompt.md
        ├── opsx-propose.prompt.md
        ├── opsx-report-issue.prompt.md      ← custom
        ├── opsx-close-issue.prompt.md       ← custom
        └── opsx-fix-issue.prompt.md         ← custom
```

## Issue artifacts

Issues are stored separately from feature changes:

```
openspec/
├── changes/          ← feature work
│   ├── <name>/
│   └── archive/
└── issues/           ← bugs & corrections
    ├── <name>/
    │   ├── .openspec.yaml   (type, severity, created)
    │   ├── issue.md         (report)
    │   ├── tasks.md         (optional, multi-step fixes)
    │   └── fix.md           (generated on close — root cause, changes, verification)
    └── archive/
```

## License

Skills based on [Fission-AI/OpenSpec](https://github.com/Fission-AI/OpenSpec) (MIT).
Custom issue workflow additions by HenryLau1103.
