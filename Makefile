# Build the casebook with pdflatex + bibtex.
# Usage: make          -> output/agentic-ai-healthcare-casebook.pdf
#        make clean    -> remove auxiliary files

MAIN      = main
OUTDIR    = output
PDF       = $(OUTDIR)/agentic-ai-healthcare-casebook.pdf
LATEX     = pdflatex -interaction=nonstopmode -halt-on-error
BIBTEX    = bibtex

.PHONY: all pdf clean

all: pdf

pdf: $(PDF)

$(PDF): $(MAIN).tex casebook.sty references.bib $(wildcard frontmatter/*.tex) $(wildcard chapters/*.tex) $(wildcard backmatter/*.tex)
	mkdir -p $(OUTDIR)
	$(LATEX) $(MAIN).tex
	$(BIBTEX) $(MAIN)
	$(LATEX) $(MAIN).tex
	$(LATEX) $(MAIN).tex
	cp $(MAIN).pdf $(PDF)
	cp $(MAIN).pdf draft/agentic-ai-healthcare-casebook-draft.pdf
	@echo "Built $(PDF)"

clean:
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk *.synctex.gz
	rm -rf $(OUTDIR)