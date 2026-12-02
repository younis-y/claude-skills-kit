---
name: block-live-connection-string-in-bash
enabled: true
event: bash
action: block
pattern: postgres(?:ql)?://[^\s:@/]+:(?!<|\*|\.\.\.|…|password|PASSWORD|YOUR|changeme)[^\s@/]{3,}@(?!localhost|127\.0\.0\.1|0\.0\.0\.0|\[?::1)
---

🛑 **Blocked: this command contains a live database connection string.**

A `postgres://` or `postgresql://` URL with a real password and a non-local
host appears in the command text. Commands are recorded, so this leaks the
credential into shell history, the session transcript, and anything that
scrapes either, even when the command itself is harmless.

**What to do instead:**

- `source .env` first, then use `psql "$DATABASE_URL"`.
- Never pass the literal to `psql`, `pg_dump`, `git commit -m`, `echo` or a
  heredoc.
- To write it into a gitignored `.env`, use an editor rather than a shell
  command, so it stays out of history.

Localhost URLs with passwords are allowed.
