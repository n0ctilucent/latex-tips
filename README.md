# latex-tips

[![ORCID](https://img.shields.io/badge/ORCID-0000--0003--4586--8500-brightgreen)](https://orcid.org/0000-0003-4586-8500) [![Build LaTeX Document](https://github.com/n0ctilucent/latex-tips/actions/workflows/latex.yaml/badge.svg)](https://github.com/n0ctilucent/latex-tips/actions/workflows/latex.yaml) [![Bandit Security Checks](https://github.com/n0ctilucent/latex-tips/actions/workflows/bandit.yml/badge.svg)](https://github.com/n0ctilucent/latex-tips/actions/workflows/bandit.yml)

House standards, reusable templates, and practical LaTeX ways of working for research white papers, journal articles, books, and Beamer slide decks.

## Documentation & Guides

- [**Research Papers & White Papers**](docs/paper.md) — Two-column layout boilerplate, `draftwatermark` v3.x conventions, full-width floats (`figure*`/`table*`), code listings, URL wrapping, common pitfalls, and build/verification workflow.
- [**Documentation Index & Tooling**](docs/README.md) — Editors (VS Code LaTeX Workshop, TeXstudio) and general overview.
- [**Slides (Beamer)**](docs/slides.md) — Slide deck linting and Beamer tips.
- [**Docker Build Environments**](docs/docker.md) — Containerized LaTeX builds.
- [**OpenBSD Setup**](docs/openbsd.md) — Package setup for OpenBSD hosts.

## Templates

- [**Two-Column Research White Paper**](templates/two-column-whitepaper/whitepaper.tex) — Standalone, zero-`--shell-escape` two-column starter with full-width title/abstract, `DRAFT` watermark, TikZ diagram, `booktabs` table, styled `listings` code boxes, and balanced final columns.
- [**Single-Column Paper Template**](paper/paper.tex) — Modular `preamble.tex` + `frontmatter/` paper starter ([sample PDF](paper/paper.pdf)).
- [**Beamer Slide Templates**](beamer-example-work/beamer-example.tex) — Presentation decks with custom title/section backgrounds.

## Quick Build

```bash
# Compile PDF (handles multi-pass cross-references automatically)
latexmk -pdf -interaction=nonstopmode whitepaper.tex

# Remove auxiliary build files while keeping the PDF
latexmk -c whitepaper.tex

# Render PDF pages to PNG for visual layout QA
pdftoppm -png -r 150 whitepaper.pdf page
```
