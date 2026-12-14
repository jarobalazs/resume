"""Copies <title>/author/description/keywords from resume.html into the PDF's document info."""
import re
import sys
from html import unescape

from pypdf import PdfWriter

html_path, pdf_path = sys.argv[1], sys.argv[2]
html = open(html_path, encoding="utf-8").read()


def meta(name):
    m = re.search(rf'<meta name="{name}" content="([^"]*)"', html)
    return unescape(m.group(1)) if m else ""


title = unescape(re.search(r"<title>(.*?)</title>", html).group(1))

# clone_from keeps the structure tree, so the PDF stays tagged
writer = PdfWriter(clone_from=pdf_path)
writer.add_metadata({
    "/Title": title,
    "/Author": meta("author"),
    "/Subject": meta("description"),
    "/Keywords": meta("keywords"),
    "/Creator": "resume.html (Chromium print-to-PDF)",
})
writer.write(pdf_path)
