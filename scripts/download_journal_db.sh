#!/bin/bash
# Install journal ranking database from bundled zip
set -e

JOURNAL_DIR="$HOME/.claude/journal-data"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZIP_FILE="$SCRIPT_DIR/journal-data.zip"

echo "=== Installing journal ranking database ==="

if [ ! -f "$ZIP_FILE" ]; then
    echo "Error: journal-data.zip not found at $ZIP_FILE"
    exit 1
fi

mkdir -p "$JOURNAL_DIR"

python -c "
import zipfile, sys
zf = zipfile.ZipFile('$ZIP_FILE', 'r')
for name in zf.namelist():
    zf.extract(name, '$JOURNAL_DIR')
    print(f'  extracted: {name}')
zf.close()
"

echo ""
echo "Done. Journal database installed to: $JOURNAL_DIR"
echo "  JCR2024.csv       — JCR 2024 Impact Factors (~22,000 journals)"
echo "  CAS2025.csv       — CAS Journal Ranking 2025 (~22,000 journals)"
echo "  PKU_Core_2021.csv — PKU Chinese Core Journals (1,991 journals)"
echo "  CCF2026.csv       — CCF Conference Rankings (681 venues)"
