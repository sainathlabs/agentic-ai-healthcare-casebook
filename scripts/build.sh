#!/usr/bin/env bash
# Build the casebook. Portable alternative to `make`.
set -euo pipefail

cd "$(dirname "$0")/.."
mkdir -p output draft

echo "[1/4] pdflatex pass 1"
pdflatex -interaction=nonstopmode -halt-on-error main.tex

echo "[2/4] bibtex"
bibtex main

echo "[3/4] pdflatex pass 2"
pdflatex -interaction=nonstopmode -halt-on-error main.tex

echo "[4/4] pdflatex pass 3"
pdflatex -interaction=nonstopmode -halt-on-error main.tex

cp main.pdf output/agentic-ai-healthcare-casebook.pdf
cp main.pdf draft/agentic-ai-healthcare-casebook-draft.pdf
echo "Built output/agentic-ai-healthcare-casebook.pdf"