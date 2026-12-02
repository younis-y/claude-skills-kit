#!/usr/bin/env bash
# Install the shared skills and plugins into Claude Code (macOS / Linux).
# Safe to re-run: anything you already have is left alone.
#
#   bash install.sh                            every skill pack + every plugin that needs no account
#   bash install.sh --list                     show the skill packs
#   bash install.sh --packs languages,testing  only these skill packs (comma-separated)
#   bash install.sh --integrations             also GitHub, GitLab, Linear, Firebase, Terraform, Laravel (need tokens)
#   bash install.sh --skills-only | --plugins-only
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills"
PACKS=""; DO_SKILLS=1; DO_PLUGINS=1; INTEGRATIONS=0

while [ $# -gt 0 ]; do
  case "$1" in
    --list)
      for p in "$HERE"/skills/*/; do
        printf "  %-14s %3s skills\n" "$(basename "$p")" "$(ls -d "$p"*/ | wc -l | tr -d ' ')"
      done
      exit 0 ;;
    --packs) PACKS=",${2:-},"; shift ;;
    --integrations) INTEGRATIONS=1 ;;
    --skills-only) DO_PLUGINS=0 ;;
    --plugins-only) DO_SKILLS=0 ;;
    *) echo "Unknown option: $1 (see the top of this file)"; exit 1 ;;
  esac
  shift
done

has_synced() { ls -d "$DEST"/synced/*/"$1" >/dev/null 2>&1; }

if [ "$DO_SKILLS" = 1 ]; then
  mkdir -p "$DEST"
  added=0; skipped=0
  for pack in "$HERE"/skills/*/; do
    pname="$(basename "$pack")"
    if [ -n "$PACKS" ] && [[ "$PACKS" != *",$pname,"* ]]; then continue; fi
    echo "== $pname =="
    for d in "$pack"*/; do
      name="$(basename "$d")"
      if [ -e "$DEST/$name" ]; then
        echo "  skip   $name (already installed)"; skipped=$((skipped+1))
      elif has_synced "$name"; then
        echo "  skip   $name (already provided by your Claude organisation)"; skipped=$((skipped+1))
      else
        cp -R "$d" "$DEST/$name" && echo "  added  $name" && added=$((added+1))
      fi
    done
  done
  echo "Skills: $added added, $skipped already there."

  echo
  echo "== Hookify rules -> $HOME/.claude =="
  for r in "$HERE"/hookify-rules/*.local.md; do
    n="$(basename "$r")"
    if [ -e "$HOME/.claude/$n" ]; then echo "  skip   $n"; else cp "$r" "$HOME/.claude/$n" && echo "  added  $n"; fi
  done
fi

[ "$DO_PLUGINS" = 1 ] || { echo; echo "Done. Restart Claude Code."; exit 0; }

if ! command -v claude >/dev/null 2>&1; then
  echo
  echo "Claude Code isn't on PATH, so plugins were skipped."
  echo "Install it (curl -fsSL https://claude.ai/install.sh | bash), then run: bash install.sh --plugins-only"
  exit 0
fi

# Anthropic-maintained plugins that need no account.
WORKFLOW=(superpowers feature-dev code-review pr-review-toolkit code-simplifier commit-commands hookify
          ralph-loop claude-md-management claude-code-setup session-report project-artifact receipts)
BUILD=(frontend-design playground plugin-dev mcp-server-dev agent-sdk-dev code-modernization mcp-tunnels)
SECURITY=(security-guidance claude-security)
TOOLS=(playwright serena context7)
LSP=(pyright-lsp typescript-lsp gopls-lsp rust-analyzer-lsp clangd-lsp csharp-lsp jdtls-lsp
     kotlin-lsp php-lsp ruby-lsp lua-lsp swift-lsp)
INTEG=(github gitlab linear firebase terraform laravel-boost)

PLUGINS=("${WORKFLOW[@]}" "${BUILD[@]}" "${SECURITY[@]}" "${TOOLS[@]}" "${LSP[@]}")
has_synced skill-creator || PLUGINS+=(skill-creator)
[ "$INTEGRATIONS" = 1 ] && PLUGINS+=("${INTEG[@]}")

install_plugin() {
  if claude plugin install "$1" >/dev/null 2>&1; then echo "  ok     $1"
  else echo "  FAILED $1  (try: claude plugin install $1)"; fi
}

echo
echo "== Plugins =="
claude plugin marketplace add anthropics/claude-plugins-official >/dev/null 2>&1 || true
for p in "${PLUGINS[@]}"; do install_plugin "$p@claude-plugins-official"; done

# Anthropic's Word / PDF / PowerPoint / Excel skills, unless your organisation already provides them.
if ! has_synced docx; then
  claude plugin marketplace add anthropics/skills >/dev/null 2>&1 || true
  install_plugin "document-skills@anthropic-agent-skills"
fi

# Vendor plugins I use (free; Vercel and Cloudflare need their own login to do anything).
claude plugin install vercel@claude-plugins-official >/dev/null 2>&1 && echo "  ok     vercel" || echo "  FAILED vercel"
claude plugin marketplace add cloudflare/skills >/dev/null 2>&1 || true
install_plugin "cloudflare@cloudflare"

# MCP servers (remote; each asks you to sign in via /mcp the first time).
echo
echo "== MCP servers =="
for m in "crosswalk https://mcp.crosswalk.to" "perplexity https://www.perplexity.ai/rest/computer/mcp"; do
  set -- $m
  if claude mcp add --scope user --transport http "$1" "$2" >/dev/null 2>&1; then echo "  ok     $1"; else echo "  skip   $1 (already there?)"; fi
done

echo
echo "Done. Restart Claude Code, then type / to see everything."
echo "Language servers only work once that language's server is installed (e.g. npm i -g pyright)."
echo "More plugins that need a vendor account: see VENDOR-PLUGINS.md."
