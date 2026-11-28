#!/bin/bash
# Build dist/PoormansConsole-UserDocumentation.pdf from the feature overview, the manual and the catalogue.
set -e

cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 scripts/build_pdf.py "$@"
