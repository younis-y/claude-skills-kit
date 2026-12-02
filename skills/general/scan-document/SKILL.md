---
name: scan-document
description: Use when the user wants to scan, OCR, digitize, or extract text from an image or PDF on macOS — receipts, invoices, screenshots, forms, book pages, scanned documents, photos of text. Runs fully on-device with Apple's Vision framework; no cloud, no API key, no model download.
---

# Scan Document (Mac-native OCR)

## Overview

Extract text from images and PDFs using macOS's built-in Vision OCR. Everything runs locally on the Neural Engine — no internet, no API keys, no Python, no model weights. The engine is `scripts/ocr.swift`, a self-contained Swift script driven through the `swift` interpreter.

## When to use

- "Scan / OCR / read the text from this image or PDF"
- "Extract / pull the text out of this receipt, invoice, screenshot, form, or scan"
- "Digitize these pages" / "what does this document say"

Not for: understanding or summarizing a page's *meaning* rather than its text — for that, just read the file directly with your own vision. Not for layout/table reconstruction or bounding boxes (out of scope).

## Quick reference

| Input | Command |
|-------|---------|
| Single image (png/jpg/jpeg/tiff/heic/gif) | `swift <skill>/scripts/ocr.swift <image>` |
| PDF (any page count) | `swift <skill>/scripts/ocr.swift <file.pdf>` |
| Force language(s) | add `--langs en-US,fr-FR` |

`<skill>` is this skill's directory. Output goes to stdout: plain text for images, Markdown with `## Page N` headers for PDFs. PDFs are rendered page-by-page via PDFKit — no external tools needed.

## Workflow

1. **Confirm the engine is available.** OCR needs the `swift` runtime (Xcode Command Line Tools). If `swift --version` fails, tell the user to run `xcode-select --install` once, then retry. Don't attempt a workaround silently.
2. **Run the script** on the file the user pointed at. Capture stdout.
3. **Return the text**, lightly cleaned if the user asked (e.g. as a table or list). By default, save it next to the source as `<name>.md` only if the user wants a file; otherwise show it inline.

Example:
```
swift ~/.claude/skills/scan-document/scripts/ocr.swift ~/Downloads/receipt.jpg
```

## Common mistakes

- **Running `./ocr.swift` directly** may hit permission or shebang issues. Always invoke via `swift <path>` — it's the reliable path.
- **Blurry / low-contrast source** → poor OCR. If results look garbled, ask the user for a sharper scan or a higher-resolution photo; the engine can't recover detail that isn't there.
- **Wrong language guess** on non-English text → pass `--langs` explicitly (e.g. `--langs zh-Hans` for simplified Chinese).
- **Mixed-script documents** (e.g. Arabic + English, Chinese + English) → pass *both* languages explicitly, e.g. `--langs ar-SA,en-US`. Tested: giving Vision the second script improves *both* scripts — including transliterated names in the Latin text — versus auto-detect.
- **Assuming a GPU model like Unlimited-OCR is needed** — it isn't, and it can't run on this Mac. Vision handles standard document OCR on-device.

## Fallbacks

- No `swift`: `xcode-select --install`, or use a different engine (`brew install tesseract` then `tesseract <img> stdout`).
- Need meaning, not raw text: read the file directly with your own vision instead of OCR.
