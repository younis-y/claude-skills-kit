# Claude skills kit

My Claude Code skills and plugins, ready to install on a new machine or account.

## Install (Claude Code)

Mac / Linux:

```bash
git clone https://github.com/younis-y/claude-skills-kit.git && ./claude-skills-kit/install.sh
```

Windows (PowerShell):

```powershell
git clone https://github.com/younis-y/claude-skills-kit.git; .\claude-skills-kit\install.ps1
```

This copies `skills/` into `~/.claude/skills` and installs the plugins in `plugins.txt`. Restart Claude Code afterwards.

## No git or terminal? Upload instead

On claude.ai, open Settings > Capabilities > Skills > Upload skill and upload a zip from `upload/`, one at a time. Uploaded skills also sync to Claude Code on that account.

## What's in it

| Skill | Use |
|---|---|
| ponytail, ponytail-review, ponytail-audit, ponytail-debt | smallest-change coding, reviews, repo audits |
| python-testing, eval-harness, mle-workflow, ml-adoption-playbook | testing, evals, ML engineering |
| postgres-patterns, database-migrations | SQL and schema changes |
| architecture-decision-records, intent-driven-development, recursive-decision-ledger | decisions and specs |
| good-readme, humanizer, tailoring-application-documents | writing |
| scientific-thinking-scholar-evaluation | reviewing papers and research |
| scrapling-official | web scraping (needs `pip install scrapling`) |
| scan-document | on-device OCR (macOS only) |
| astryx | UI design system (needs `npm i -g @astryxdesign/cli`) |

Plugins: superpowers, hookify, ralph-loop, vercel, cloudflare.

Left out on purpose: employer-specific skills, personal tools (job search, local memory server), and Anthropic's built-in skills (docx, pdf, pptx, xlsx, etc.), which every account already has.
