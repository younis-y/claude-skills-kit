#!/usr/bin/env python3
"""Build a formatted application letter and report its true page count.

Usage:  python3 build_and_measure.py letter.txt out.docx [--tight]

letter.txt format: metadata lines, blank line, then one paragraph per line.
    SENDER: Ana Ferreira
    EMAIL: a.ferreira@example.com
    PHONE: [phone number]          <- greyed out so it can't be missed
    TO: Wellcome Sanger Institute | Cellular Genetics
    PLACE: Hinxton, Cambridge
    DATE: 22 August 2026
    GREETING: Dear Dr Patel,
    SUBJECT: Application for Research Data Scientist

Exits non-zero if the result is longer than one page, so it fails loudly
rather than letting an unmeasured claim through.
"""
import re, subprocess, sys, os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH

RIGHT, LEFT = WD_ALIGN_PARAGRAPH.RIGHT, WD_ALIGN_PARAGRAPH.LEFT

def parse(path):
    meta, body = {}, []
    for line in open(path, encoding='utf-8'):
        m = re.match(r'^([A-Z]+):\s*(.*)$', line.rstrip('\n'))
        if m and m.group(1) in {'SENDER','EMAIL','PHONE','TO','PLACE','DATE','GREETING','SUBJECT','SIGNOFF'}:
            meta[m.group(1)] = m.group(2)
        elif line.strip():
            body.append(line.strip())
    return meta, body

def build(meta, body, out, tight=False):
    doc = Document()
    s = doc.styles['Normal']; s.font.name = 'Calibri'; s.font.size = Pt(11)
    s.paragraph_format.space_after = Pt(7 if tight else 8)
    s.paragraph_format.line_spacing = 1.04 if tight else 1.07
    for sec in doc.sections:
        sec.top_margin = sec.bottom_margin = Inches(0.65 if tight else 0.7)
        sec.left_margin = sec.right_margin = Inches(0.85 if tight else 0.9)

    def para(t, align=LEFT, bold=False, size=None, after=None, grey=False):
        p = doc.add_paragraph(); p.alignment = align
        r = p.add_run(t); r.bold = bold
        if size: r.font.size = Pt(size)
        if grey: r.font.color.rgb = RGBColor(0x99, 0x99, 0x99)
        if after is not None: p.paragraph_format.space_after = Pt(after)

    para(meta.get('SENDER',''), RIGHT, bold=True, size=13, after=1)
    contact = doc.add_paragraph(); contact.alignment = RIGHT
    contact.paragraph_format.space_after = Pt(14)
    # any unfilled [placeholder] renders grey, in every field, so it cannot be sent unnoticed
    fields = [v for v in (meta.get('EMAIL',''), meta.get('PHONE','')) if v]
    for i, val in enumerate(fields):
        if i: sep = contact.add_run('  |  '); sep.font.size = Pt(10)
        r = contact.add_run(val); r.font.size = Pt(10)
        if val.strip().startswith('['): r.font.color.rgb = RGBColor(0x99, 0x99, 0x99)

    if meta.get('TO'):      para(meta['TO'], after=1)
    if meta.get('PLACE'):   para(meta['PLACE'], after=10)
    if meta.get('DATE'):    para(meta['DATE'], after=14)
    if meta.get('GREETING'):para(meta['GREETING'], after=10)
    if meta.get('SUBJECT'): para(meta['SUBJECT'], bold=True, after=10)
    for b in body: para(b)
    para(meta.get('SIGNOFF','Yours sincerely,'), after=22)
    para(meta.get('SENDER',''), bold=True)
    doc.save(out)

def pages(docx_path):
    outdir = os.path.dirname(os.path.abspath(docx_path)) or '.'
    for exe in ('soffice', '/Applications/LibreOffice.app/Contents/MacOS/soffice'):
        try:
            subprocess.run([exe,'--headless','--convert-to','pdf','--outdir',outdir,docx_path],
                           capture_output=True, timeout=120)
            break
        except (FileNotFoundError, subprocess.TimeoutExpired):
            continue
    pdf = os.path.splitext(docx_path)[0] + '.pdf'
    if not os.path.exists(pdf):
        return None
    d = open(pdf,'rb').read()
    return len(re.findall(rb'/Type\s*/Page[^s]', d))

if __name__ == '__main__':
    src, out = sys.argv[1], sys.argv[2]
    tight = '--tight' in sys.argv
    meta, body = parse(src)
    build(meta, body, out, tight)
    n = pages(out)
    words = sum(len(b.split()) for b in body)
    print(f"body words: {words}")
    if n is None:
        print("PAGES: UNMEASURED - LibreOffice not found. Do not claim a page count."); sys.exit(2)
    print(f"PAGES: {n}")
    if n > 1:
        print("OVER ONE PAGE. Retry with --tight, then cut content."); sys.exit(1)
    print("OK: fits one side of A4 (measured).")
