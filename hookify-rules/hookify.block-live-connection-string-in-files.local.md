---
name: block-live-connection-string-in-files
enabled: true
event: file
action: block
conditions:
  - field: content
    operator: regex_match
    pattern: postgres(?:ql)?://[^\s:@/]+:(?!<|\*|\.\.\.|…|password|PASSWORD|YOUR|changeme)[^\s@/]{3,}@(?!localhost|127\.0\.0\.1|0\.0\.0\.0|\[?::1)
---

🛑 **Blocked: this writes a live database connection string to a file.**

The text contains a `postgres://` or `postgresql://` URL carrying a real
password and a non-local host. Written into a **tracked** file, even
`.env.example`, it sits in git history until scrubbed with `git-filter-repo`,
and leaks the moment the repo gets a remote.

**What to do instead:**

- Put the real value in `.env`, and check `.env` is in `.gitignore`.
- In any tracked file, including `.env.example`, use the redacted form
  `postgresql://...@<host>:5432/<db>` and a comment saying where to get the value.
- Reference it as `"$DATABASE_URL"` rather than pasting the literal.

**If the file really is gitignored and the literal belongs there**, disable this
rule for the one write by setting `enabled: false` in
`~/.claude/hookify.block-live-connection-string-in-files.local.md`.

Localhost URLs with passwords are allowed, so the scratch databases are
unaffected. Redacted and angle-bracket placeholders are allowed.

Note on the field: this checks `content`, which the engine resolves to Write's
`content` and Edit's `new_string`. The simple `pattern:` form would have
inferred `new_text`, which only ever reads `new_string`, so it would have
missed every Write. A Write is what caused the incident.
