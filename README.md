# Younis's Claude skills

176 skills in 11 packs, 47 plugins, 2 MCP servers the installer adds, and a catalogue of 216 more vendor plugins. Built for any kind of development.

```
skills/<pack>/       one folder per skill, grouped into packs (list below)
claude-ai-uploads/   every skill as its own .zip, for the Claude app
hookify-rules/       3 rules that block a live Postgres password reaching a file or the shell
VENDOR-PLUGINS.md    216 third-party plugins (Stripe, Sentry, Supabase, Vercel...). Need your own account.
REVIEW.md            how the third-party skills were checked, and what was left out
install.sh / .ps1    Claude Code installer for Mac / Windows
```

## Packs

| Pack | Skills | What's in it |
|---|---:|---|
| `general` | 20 | Younis's picks: ponytail (lean coding + reviews), Astryx UI, humanizer, OCR, scraping (Scrapling), Postgres, migrations, pytest, ML workflow, ADRs |
| `anthropic` | 4 | From Anthropic: build MCP servers, test web apps in a real browser, single-file web apps, generative art |
| `languages` | 29 | Python, Django, FastAPI, Go, Rust, C++, .NET, Java, Spring Boot, Quarkus, Kotlin, Swift, Dart, Perl, Laravel, Rails, NestJS, Bun |
| `frontend` | 26 | React, Next.js, Vue, Nuxt, Angular, React Native, Flutter, SwiftUI, Vite, motion, accessibility, i18n, SEO, slides |
| `data` | 9 | MySQL, Redis, ClickHouse, Prisma, Exposed, PyTorch, bulk data movement, regex vs LLM parsing |
| `architecture` | 14 | API design, contract-first, hexagonal, error handling, caching, latency-critical systems, backend patterns |
| `testing` | 24 | TDD and verification loops per language, Playwright E2E, React tests, benchmarks, browser QA, Windows desktop E2E |
| `devops` | 16 | Docker, Kubernetes, deployment, Git and GitHub ops, canary checks, dashboards, network automation |
| `security` | 9 | Framework hardening (Django, Laravel, Spring, Quarkus, Perl), PHI handling, DeFi and trading-agent security, bug hunting |
| `agents` | 20 | Building with LLMs: agent harnesses, evals, cost-aware pipelines, MCP servers, context budgets, multi-reviewer checks |
| `docs` | 5 | Codebase onboarding, code tours, living docs, product briefs, literature reviews |

## Install

**Claude Code, Mac**

    bash install.sh                                  # everything that needs no account
    bash install.sh --packs languages,testing        # only these packs
    bash install.sh --list                           # show packs
    bash install.sh --integrations                   # also GitHub, GitLab, Linear, Firebase, Terraform, Laravel (need tokens)
    bash install.sh --skills-only | --plugins-only

**Claude Code, Windows**: the same with `install.ps1` and `-Packs`, `-List`, `-Integrations`, `-SkillsOnly`, `-PluginsOnly`:

    powershell -ExecutionPolicy Bypass -File install.ps1 -Packs languages,testing

Both scripts skip anything you already have, including skills your Claude organisation already syncs to you, and copy the hookify rules into `~/.claude/`. Restart Claude Code afterwards.

**Install what you'll use.** Every installed skill puts its one-line description into each session. All 171 together add about 14,500 tokens before you type anything, and more skills means more chances Claude picks the wrong one. `--packs` keeps it to your stack.

**Claude app (claude.ai or desktop)**: Settings → Capabilities → Skills → Upload skill, one zip at a time from `claude-ai-uploads/`. Upload the ones you'll use.

## Plugins the installer adds

All maintained or curated by Anthropic, from the official marketplace.

| Group | Plugins |
|---|---|
| Workflow | `superpowers`, `feature-dev`, `code-review`, `pr-review-toolkit`, `code-simplifier`, `commit-commands`, `hookify`, `ralph-loop`, `claude-md-management`, `claude-code-setup`, `session-report`, `project-artifact`, `receipts` |
| Build | `frontend-design`, `playground`, `plugin-dev`, `mcp-server-dev`, `agent-sdk-dev`, `code-modernization`, `mcp-tunnels` |
| Security | `security-guidance`, `claude-security` |
| Tools | `playwright`, `serena`, `context7` |
| Vendor | `vercel`, `cloudflare` (need your own login to do anything) |
| Language servers | `pyright-lsp`, `typescript-lsp`, `gopls-lsp`, `rust-analyzer-lsp`, `clangd-lsp`, `csharp-lsp`, `jdtls-lsp`, `kotlin-lsp`, `php-lsp`, `ruby-lsp`, `lua-lsp`, `swift-lsp` |
| Integrations (`--integrations`, need tokens) | `github`, `gitlab`, `linear`, `firebase`, `terraform`, `laravel-boost` |
| Also | `skill-creator` (unless your organisation provides it), `document-skills` from Anthropic's skills marketplace (unless your organisation provides docx) |

Language servers only work once that language's server is installed (for example `npm i -g pyright typescript-language-server`). `context7` sends documentation lookups to Context7's hosted service. `playwright` and `serena` fetch their latest release when they start.

**MCP servers** (added at user scope): `crosswalk` and `perplexity`. Both are remote; sign in through `/mcp` the first time. The local `memos` server is not included.

## Extra setup for a few skills

| Skill | Setup |
|---|---|
| `scrapling-official` | `pip install "scrapling[all]>=0.4.15"` then `scrapling install --force` |
| `scan-document` | macOS only. Needs `xcode-select --install` once |
| `astryx` | `npm i -g @astryxdesign/cli` |
| `tailoring-application-documents` | LibreOffice (`soffice`) to measure page counts |
| `remotion-video-creation` | Remotion needs a paid company licence for firms with 4 or more staff |
| `codehealth-mcp` | CodeScene MCP and a `CS_ACCESS_TOKEN`; check CodeScene's privacy terms before pointing it at firm code |
| `csharp-testing` | FluentAssertions v8+ needs a paid licence; pin v7 |
| Everything else | See "Included with a caveat" in REVIEW.md |

## Licences

- ECC skills: MIT, © Affaan Mustafa. See `skills/ECC-LICENSE.txt`.
- Anthropic skills in `skills/anthropic/`: Apache 2.0, licence inside each folder.
- Anthropic's Word, PDF, PowerPoint and Excel skills are not redistributable, so the installer pulls them from Anthropic's own marketplace instead of copying them.

## Left out

- `jobscan`: drives a personal tool on my Mac and does nothing anywhere else.
- `claude-api` and `skill-creator` skill copies: Claude Code already ships them.
- 17 third-party skills that failed review. See REVIEW.md.
