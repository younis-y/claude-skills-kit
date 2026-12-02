# How the third-party skills were reviewed

The 152 skills in the language, frontend, data, architecture, testing, devops, security, agents and docs packs come from ECC (github.com/affaan-m/ecc, MIT licence, commit ef648e01). 169 of its 293 skills were development-related and went through review. The rest cover marketing, logistics, social media and ECC managing itself, and were not considered.

Each of the 169 was:

1. Statically scanned with NVIDIA SkillSpector 2.12.0, one skill at a time.
2. Checked for hidden Unicode (zero-width, bidi and tag characters). None found.
3. Read in full, every file including scripts, against fixed exclusion rules: installs hooks or edits agent config unasked; sends code or data to a third party beyond its purpose; auto-runs remote code; reads credentials beyond need; prompt-injection text; unattended agent loops; commits, pushes or destructive commands without confirmation; requires a paid service; or broken without the rest of ECC.
4. Every scanner HIGH or CRITICAL finding confirmed or refuted with a file and line. Almost all were false positives: HTML comments in code samples read as "hidden instructions", and docs that mention `rm -rf` or force-push in order to warn against them.

Result: 152 included, 17 left out. Nothing was installed or run during review. The general skills, the four Anthropic skills and the Anthropic plugins were not part of this pass: they are Younis's, already reviewed on 1-2 Oct 2026, or Anthropic's own.

## Left out

| Skill | Why |
|---|---|
| `agent-eval` | Wraps a third-party CLI from an individual's GitHub that has not been reviewed. |
| `autonomous-loops` | Unattended claude -p loops that commit, push and auto-merge; infinite mode; NanoClaw needs ECC scripts. Deprecated alias. |
| `blueprint` | Broken without ECC: README-style stub; /blueprint command, review checklist, mutation protocol not shipped. |
| `continuous-agent-loop` | Broken without ECC: thin router to ECC-only skills and commands (ralphinho, nanoclaw, /quality-gate, /harness-audit). |
| `dmux-workflows` | Broken without ECC: relies on ECC orchestrate-worktrees.js that launches codex exec agent workers. |
| `documentation-lookup` | Broad trigger sends whole questions to Context7, a third-party service. The context7 plugin does the same job on demand. |
| `flox-environments` | Vendor-written; pushes Flox unprompted and encourages agent self-installs past sandbox limits. |
| `hipaa-compliance` | Broken without ECC: thin router deferring to healthcare-phi-compliance skill and healthcare-reviewer agent. |
| `opensource-pipeline` | Broken without ECC: spawns ECC-only forker/sanitizer/packager agents; secret-stripping safety gate missing before public push. |
| `ralphinho-rfc-pipeline` | Directs autonomous multi-agent build, merge queue and open-ended retries with no human approval gate; thin ECC loop outline. |
| `recsys-pipeline-architect` | Suggests an unpinned npx install of unreviewed upstream code. |
| `safety-guard` | Broken without ECC: promises PreToolUse hooks and /safety-guard command, ships neither; gives false sense of protection. |
| `security-review` | Clashes with Claude Code's built-in /security-review; samples run unpinned tools. |
| `security-scan` | Agent installs and runs unpinned npx ecc-agentshield over config holding secrets; --fix and init rewrite settings.json, CLAUDE.md. |
| `strategic-compact` | Broken without ECC: core suggest-compact.js hook not shipped; tells user to wire it into ~/.claude/settings.json. |
| `tdd-workflow` | Auto-commits after every RED/GREEN/refactor stage without asking; Step 0 runs ECC-only scripts/setup-package-manager.js. |
| `ui-to-vue` | Wraps obscure npm package that uploads screenshots to Alibaba DashScope; paid third-party API, unvetted code. |

## Included with a caveat

Worth knowing before you rely on them.

| Skill | Needs | Caveat |
|---|---|---|
| `agent-architecture-audit` |  | Read-only rg audit checklist; overbroad MANDATORY trigger wording and cross-refs to absent ECC skills. |
| `agent-introspection-debugging` |  | Safe self-debug workflow; optional cross-references to other ECC skills not shipped. |
| `agent-self-evaluation` |  | Local rubric and offline Python scorer; broad "after any task" trigger adds overhead; Stop hook is optional, opt-in. |
| `angular-developer` | Node.js, Angular CLI | Angular reference docs; runs ng build and may npx @angular/cli@latest new when asked to scaffold. |
| `backend-patterns` |  | Static Node/Next patterns; sample bugs (similarity sort reversed, invalid jsonb INSERT). Scanner HIGH false positive. |
| `benchmark` | browser MCP | Thin perf checklist; fires 100 requests per API endpoint, writes .ecc/benchmarks; mentions ECC commands optionally. |
| `browser-qa` | browser automation MCP (Playwright or Chrome) | Good read-only-by-default QA checklist; prefers your real Chrome session, use test credentials only. |
| `canary-watch` | browser automation (Playwright) | Spec only, no scripts; agent improvises checks. Sustained mode loops for hours; ignore hook suggestion. |
| `click-path-audit` |  | Read-only UI state audit method; full-app mode suggests 8 parallel subagents and an author-specific page list. |
| `clickhouse-io` | ClickHouse | Safe reference; caveat: "high cardinality first" ordering advice contradicts ClickHouse docs, some sample queries flawed. |
| `code-tour` | CodeTour VS Code extension | Writes only .tours JSON files; tours need the CodeTour extension to view. |
| `codebase-onboarding` |  | Read-only recon; caveat: writes project CLAUDE.md even on plain onboard me request. |
| `codehealth-mcp` | CodeScene MCP, CS_ACCESS_TOKEN | Opt-in user-configured MCP; unpinned npx -y package; check CodeScene privacy terms before analysing firm code. |
| `config-gc` |  | User-triggered ~/.claude cleanup; edits settings and moves memory only after per-item y/n, with backups and soft-delete. |
| `context-budget` |  | Read-only token audit; mentions ECC /context-budget command not shipped, works without it. Estimates are rough. |
| `cost-aware-llm-pipeline` | LLM API account (Anthropic) | Sound routing/budget patterns; hard-coded pricing and model IDs will go stale, verify before use. |
| `council` |  | Launches three bounded subagents per decision (token cost); optional persistence pointers to ECC knowledge-ops and /save-session. |
| `csharp-testing` | .NET SDK | Plain xUnit guidance; caveat: FluentAssertions v8+ needs a paid commercial licence, pin v7 or swap. |
| `dashboard-builder` | Grafana or SigNoz | Short operator-first dashboard checklist, no commands; thin content, related-skill links point to other ECC skills. |
| `defi-amm-security` | slither, echidna, foundry (optional) | Solidity AMM audit checklist; asks before installing tools; niche for most users. |
| `design-system` | browser MCP (optional) | Token extraction and UI audit; /design-system flag examples have no backing command; competitor research browses external sites. |
| `django-security` |  | Sound overall; caveats: unquoted escapejs sample is XSS-prone, HttpOnly CSRF cookie breaks its AJAX snippet. |
| `django-verification` | pip-audit, bandit, safety (account), gitleaks | Loop includes mutating steps (migrate, npm audit fix, collectstatic --clear, admin superuser); confirm DB target first. |
| `docker-patterns` | Docker | Solid Docker guidance; lines 310-438 drive ECC-only plugin-setup harness, irrelevant outside ECC repo. |
| `dynamic-workflow-mode` |  | Harness-design checklist with human gates; mentions optional ECC2 control pane, harmless if absent. |
| `e2e-testing` | Node.js, Playwright | Standard Playwright patterns; trade-execution example guards real money only via NODE_ENV check, weak for finance. |
| `fastapi-patterns` |  | Sound FastAPI patterns; caveat: examples use unmaintained python-jose and passlib, prefer PyJWT/pwdlib. |
| `frontend-slides` | python-pptx; Node+Playwright for PDF export | Decks pull fonts from Google Fonts/Fontshare; export-pdf.sh npm-installs unpinned playwright into a temp dir. |
| `generating-python-installer` | Windows, Nuitka, Inno Setup | Benign, asks before building; mostly Chinese text, overstated "no risk" claims, 32-bit advice dated. |
| `git-workflow` |  | Reference only. Caveat: examples include reset --hard, branch -D, global git config with no confirm step. |
| `github-ops` | gh CLI | Strong untrusted-content guardrails; triage posts comments/labels; drop ECC-maintainer-only release checklist reference. |
| `healthcare-cdss-patterns` |  | Safe TypeScript patterns; niche clinical domain; validateDose fails open when no rules exist, not clinical-grade. |
| `healthcare-eval-harness` | Jest, jq, bc | Healthcare-specific CI gate template; assumes project test dirs exist. npx jest flags are false positives. |
| `hookify-rules` | hookify plugin (Anthropic official) | Rule-syntax reference only; inert without hookify runtime; slash-command names are ECC spellings, official uses /hookify:list. |
| `inherit-legacy-style` |  | Writes .ai-style-rules.md; CLAUDE.md or settings.json hook only after user picks; hard-hook contents unspecified. |
| `ios-icon-gen` | macOS, Xcode, internet (api.iconify.design) | Scripts reviewed clean; curl sends only icon search terms to Iconify; check per-collection icon licences. |
| `iterative-retrieval` |  | Bounded 3-cycle context retrieval pattern; illustrative pseudocode, Related section points to ECC agents and author's X post. |
| `kubernetes-patterns` | kubectl, cluster access | Solid manifests; cheatsheet includes cluster-mutating kubectl (rollout undo, scale, apply), confirm before running. |
| `laravel-security` |  | Sound Laravel hardening guide; caveat: a few examples use non-built-in APIs (sanitize_html rule, wasRecentlyLockedOut). |
| `laravel-verification` |  | Standard artisan/composer checks; inspects .env keys and rewrites local caches; queue test flagged staging-only. |
| `living-docs-governance` |  | Sound docs-governance method treating docs as untrusted; caveat: adds signposts to project CLAUDE.md/AGENTS.md by design. |
| `llm-trading-agent-security` |  | Reference code only, on-chain/DeFi focused; regex injection filter is naive, treat as illustrative not production controls. |
| `mcp-server-patterns` | Context7 MCP (optional) | Thin MCP SDK guidance; one dangling link to an ECC docs file; defers details to official docs. |
| `motion-advanced` | motion-foundations skill | Clean motion/react examples, but imports tokens from motion-foundations; ship both together. |
| `motion-patterns` | motion-foundations skill (share together) | Clean React animation patterns, but imports tokens and hook defined only in sibling motion-foundations skill. |
| `netmiko-ssh-automation` | Netmiko and SSH access to network devices | Read-only by default, config pushes gated behind explicit flag; credentials via env or getpass. |
| `product-capability` |  | Usable PRD-to-spec workflow; caveat: cites ECC template file and ECC handoff lanes not shipped with skill. |
| `product-lens` |  | Standalone product-diagnostic prompts; hand-offs to product-capability, /browser-qa, /canary-watch are ECC-only and absent. |
| `quarkus-patterns` |  | Safe Quarkus/Camel reference; caveat: opinionated, uses non-standard CustomLog/LogContext helpers as if built in. |
| `quarkus-security` |  | Safe guidance; caveat: sample validateToken stub returns true, must not be copied verbatim. |
| `quarkus-verification` | Maven or Gradle; Docker, k6, Trivy optional | Build, test and scan checklist; CI example uploads coverage to Codecov if adopted. |
| `rails-patterns` |  | Solid Rails guidance; cross-refs ECC rules/ruby/patterns.md that won't exist, but content stands alone. |
| `react-patterns` |  | Good React 18/19 guidance; dangling ECC rule/agent links; form sample puts inline server action in client file. |
| `regex-vs-llm-structured-text` | Anthropic API key (optional LLM step) | Sound design guidance; sample LLM validator sends whole document text per flagged item and is incomplete. |
| `remotion-video-creation` | Remotion (company licence if 4+ staff) | Scanner DO_NOT_INSTALL is false positives (npx remotion add); two dangling internal refs; Remotion licence applies. |
| `rules-distill` | jq | Read-only local scan scripts; edits ~/.claude/rules only after per-item user approval; spawns review subagents. |
| `santa-method` |  | Spawns 2 reviewer subagents per round (2-3x tokens); main loop capped at 3, but batch pattern recursion is uncapped. |
| `scientific-thinking-literature-review` | web search access | Rigorous literature-review method with citation checks; needs web access to PubMed, arXiv, Semantic Scholar. |
| `search-first` | gh CLI optional | Reads settings.json read-only, may spawn one research subagent; confirm before it installs packages or configures MCP. |
| `security-bounty-hunter` | semgrep (optional) | Offensive vuln triage with PoCs, in-scope targets only; semgrep --config=auto contacts Semgrep registry and sends metrics. |
| `skill-scout` | gh CLI, web search | Read-only local skill search plus GitHub/web queries; vets before install; nudges toward ECC sources. |
| `skill-stocktake` | jq, node | Local read-only skill scans; usage counts need ECC observation hook (else zero); spawns bounded subagents when invoked. |
| `springboot-verification` | Maven or Gradle, Docker (Testcontainers) | Local build/test/scan loop; caveat: unpinned OWASP plugin is slow, spotless:apply rewrites files. |
| `ui-demo` | Playwright (Node) | Local Playwright recording helpers, no external calls; demo scripts submit real forms, so point at non-production. |
| `verification-loop` |  | Local build/lint/test checks; secret grep prints matched lines into transcript; /verify reference is ECC-only. |
| `windows-desktop-e2e` | Windows, Python, pywinauto | Sound UIA test guidance; optional full-screen capture and recording could catch unrelated on-screen data. |
