---
name: block-live-connection-string-in-multiedit
enabled: true
event: file
action: block
conditions:
  - field: edits
    operator: regex_match
    pattern: postgres(?:ql)?://[^\s:@/]+:(?!<|\*|\.\.\.|…|password|PASSWORD|YOUR|changeme)[^\s@/]{3,}@(?!localhost|127\.0\.0\.1|0\.0\.0\.0|\[?::1)
---

🛑 **Blocked: a MultiEdit in this batch writes a live connection string.**

Same rule as `block-live-connection-string-in-files`, separated because
MultiEdit carries its changes in an `edits` array rather than in `content` or
`new_string`. The engine's Write/Edit field handling does not reach inside that
array, so a MultiEdit would otherwise slip past the file rule entirely.

Conditions within one rule are ANDed, so this could not be folded into the
other rule as an alternative field.

See `block-live-connection-string-in-files` for what to do instead.
