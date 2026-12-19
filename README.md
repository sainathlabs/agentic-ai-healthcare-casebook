# Evaluating and Governing Agentic AI in Healthcare: A Casebook

LaTeX source, build system, and compiled manuscript for a book aimed at
healthcare program leaders and clinicians. The book covers the evaluation and
governance of agentic AI systems in healthcare delivery: measurement
(accuracy, F1, calibration, subgroup performance), human-oversight design,
case studies in prior authorization, clinical documentation, and patient
portal triage, plus audit trails, patient-data protection, and
post-deployment monitoring.

It is written as an operational companion to Daniel W. Byrne's
*Artificial Intelligence for Improved Patient Outcomes* (Lippincott, 2023):
where Byrne provides the scientific and strategic foundation, this casebook
provides the working methods — metrics, oversight rules, audit specifications,
and monitoring plans — that program leaders need to run agentic systems safely.

## Repository structure

```
agentic-ai-healthcare-casebook/
├── main.tex                 # Master document
├── casebook.sty             # Book design: type, colors, boxes, headers
├── references.bib           # Bibliography (BibTeX, natbib author-year)
├── frontmatter/
│   ├── titlepage.tex        # Title page (edit author/title here)
│   ├── copyright.tex        # Copyright and disclaimers
│   ├── preface.tex          # Preface
│   └── howtouse.tex         # How to use this book
├── chapters/
│   ├── ch01-agentic-turn.tex
│   ├── ch02-metrics.tex
│   ├── ch03-oversight-ladder.tex
│   ├── ch04-prior-authorization.tex
│   ├── ch05-clinical-documentation.tex
│   ├── ch06-patient-portal.tex
│   ├── ch07-audit-trails.tex
│   ├── ch08-patient-data.tex
│   ├── ch09-monitoring.tex
│   ├── ch10-governance-structures.tex
│   └── ch11-operating-model.tex
├── backmatter/
│   ├── appendix-a-oversight-worksheet.tex
│   ├── appendix-b-evaluation-template.tex
│   ├── appendix-c-audit-schema.tex
│   ├── appendix-d-vendor-questionnaire.tex
│   ├── appendix-e-monitoring-spec.tex
│   └── appendix-f-glossary.tex
├── figures/                 # Static figures (TikZ diagrams live in chapters)
├── scripts/
│   └── build.sh             # Portable build script (pdflatex + bibtex)
├── draft/                   # Draft manuscript PDF
├── output/                  # Final compiled PDF
├── Makefile
├── .gitignore
└── README.md
```

## Contents at a glance

**Part I — Foundations of Evaluation**
1. When Software Starts Acting
2. The Metric That Lies (accuracy, precision, recall, F1, calibration)
3. The Oversight Ladder (deciding how much human oversight each task needs)

**Part II — Cases in Deployment**
4. The Agent That Argues with Insurers (prior authorization)
5. The Scribe That Was Never Tired (clinical documentation)
6. Triage at the Front Door (patient portal)

**Part III — Governance That Holds**
7. Making the Agent Explain Itself (audit trails)
8. When the Agent Reads Everything (patient data)
9. Watching It After Go-Live (monitoring and drift)

**Part IV — The Operating Model**
10. Who Decides? (governance structures)
11. The Loop Closed (maturity, calendar, ninety-day plan)

**Appendices** — oversight triage worksheet; evaluation specification
template; audit-trail schema; vendor questionnaire; monitoring dashboard
specification; glossary.

## Building

Requirements: a TeX Live installation with `pdflatex`, `bibtex`, and the
packages `mathpazo`, `helvet`, `microtype`, `geometry`, `fancyhdr`,
`titlesec`, `tcolorbox`, `natbib`, `booktabs`, `enumitem`, `caption`,
`etoolbox`, `array`, `hyperref`, and `tikz`. TinyTeX users can install them
with `tlmgr install psnfss microtype geometry fancyhdr titlesec tcolorbox
natbib booktabs enumitem caption hyperref pgf xcolor amsmath amsfonts
pdfcol tikzfill etoolbox`.

```bash
make            # build and place the PDF in output/
make clean      # remove auxiliary files
```

or, without make:

```bash
./scripts/build.sh
```

The build runs `pdflatex`, `bibtex`, and two more `pdflatex` passes.

## Before publishing

- Set the author name in `main.tex` (`\authorname`) and in
  `frontmatter/copyright.tex`.
- Add the ISBN when assigned.
- Replace the placeholder license statement in `LICENSE` with the license you
  choose for the text.
- The case studies are composites written for teaching. They do not describe
  real institutions, patients, or vendors, and the book is not legal advice.
  These disclaimers appear on the copyright page.

## Notes

- The bibliography uses real, verifiable sources only. Entries live in
  `references.bib`.
- Figures are drawn with TikZ so the book has no external image dependencies.
- The PDF is generated at 6 × 9 in trade trim with 10 pt Palatino.
- Tables use ragged-right paragraph columns so narrow columns do not stretch.