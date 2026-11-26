#!/bin/bash
pandoc TimingScint-Guide.md \
  --from markdown --to beamer --slide-level=2 \
  --pdf-engine=pdflatex \
  --resource-path=custom/Mutrig/docu:. \
  --output TimingScint-Guide.pdf \
  -V aspectratio=169 -V fontsize=10pt