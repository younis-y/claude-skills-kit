---
name: tailoring-application-documents
description: Use when improving, humanising, or tailoring a cover letter, personal statement, statement of purpose, CV, or fellowship or grant application against a job advert, person specification, or funding call.
---

# Tailoring application documents

## Overview

The prose is rarely the weak part. Baseline testing against a flawed draft (3 agents, rubric fixed before results) found the writing was fixed reliably and the artifact was not:

- **0/3** verified the one-page limit. All three asserted it. All three rendered to two pages.
- **0/3** produced a sendable file. All three wrote Markdown with a "delete before sending" block inside the deliverable and left 7 unfilled placeholders in the letter body.
- **1/3** wrote anything that would break if a competitor's name were swapped in.

Optimise for the artifact, not the adjectives.

## Output contract

| Part | Goes here |
|---|---|
| The document, paginated format, letter text only | A file named `Name_DocType_Org_Role.docx` |
| The measured page count | Your reply, as a number |
| Each change and the named criterion behind it | Your reply |
| Claims the person must verify | Your reply, numbered |

Commentary never goes inside the file. A file the candidate has to edit before sending is not finished work.

## Measure the page count

Word count is not a page count. Measured: bodies of 490, 532 and 597 words each rendered to two pages once a letterhead and address block were added.

```bash
soffice --headless --convert-to pdf --outdir . letter.docx >/dev/null 2>&1
python3 -c "import re;print(len(re.findall(rb'/Type\s*/Page[^s]',open('letter.pdf','rb').read())))"
```

Over by a little: tighten line spacing and margins to 0.8-0.9in first. Keep body text at 11pt or above, because LSE names shrunken fonts and narrow margins as a visible tell. Over by a lot: cut content.

`build_and_measure.py` in this directory builds a formatted letter and reports its page count in one step.

## Diagnostic pass

Run against the advert, not against taste.

| Check | Method |
|---|---|
| Swap test | Replace the organisation's name with a competitor's. If nothing breaks, the draft contains no real motivation content. (UCL's stated test.) |
| Unanswered requirement | List every requirement in the advert, tick the ones the draft evidences. Whatever the advert stresses and the draft ignores is the highest-value fix available. |
| Rhythm, not vocabulary | Count repeated sentence *openers* and repeated contrastive constructions. Three identical cleft openers is a louder tell than any single word. Reduce repeated openers and X-not-Y constructions to at most two each, spread apart. Invoke `humanizer` for the full pass. |
| Names | Confirm the organisation's own spelling of itself before submitting. |

## Gaps: mark them, never fill them

When the advert demands evidence the person never gave you, you may not invent it. Reframe what they did give you. If a real hole remains, put a bracketed marker **in the body at the point of the gap**, not in a note below the signature. A marker in the body cannot be sent unnoticed; a note under the sign-off can.

Any inference you do place in the body also gets a numbered verify-this line in your reply.

## Sourcing

Cite named criteria from named careers services, each tied to a specific defect in this draft. Careers guidance often lives in PDFs that fetching returns as binary; download and run `pdftotext -layout` locally instead of dropping the source. Two of three baseline agents lost a source that way.

## Red flags

- "Roughly one page" - you did not measure
- A `.md` deliverable containing a "delete this section" block
- Praise for the employer that names nothing the employer does
- A new fact about the candidate you cannot point to in their draft
