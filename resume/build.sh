#!/usr/bin/env bash
# Renders resume.html to ../balazs_jaro_resume.pdf with a headless Chromium browser.
set -euo pipefail
cd "$(dirname "$0")"

OUT="${1:-../balazs_jaro_resume.pdf}"

for b in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
  "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"; do
  [[ -x "$b" ]] && BROWSER="$b" && break
done
: "${BROWSER:?No Chromium-based browser found}"

"$BROWSER" --headless --disable-gpu --no-pdf-header-footer \
  --generate-pdf-document-outline --virtual-time-budget=5000 \
  --print-to-pdf="$OUT" "file://$PWD/resume.html" 2>/dev/null

if command -v uv >/dev/null; then
  uv run --quiet --no-project --with pypdf python set_metadata.py resume.html "$OUT"
else
  echo "uv not found: skipping Author/Subject/Keywords metadata" >&2
fi

echo "Wrote $OUT"
