# LaTeX Templates & Ways of Working

A collection of templates, house style conventions, and field-tested notes for producing research white papers, journal articles, books, and presentations with LaTeX.

## Guides

- [**Papers & Technical White Papers**](paper.md) — Two-column research paper layout, publisher classes (`IEEEtran`, `acmart`, `elsarticle`), `draftwatermark` v3.x settings, floats, code listings, and QA workflow.
- [**Slides**](slides.md) — Beamer decks and `lacheck` linting.
- [**Books**](book.md) — Long-form book structure notes.
- [**Docker**](docker.md) — Containerized build workflows.
- [**OpenBSD**](openbsd.md) — LaTeX packages on OpenBSD.

## Editor & Tooling References

- [Compiling TeXstudio on different platforms](https://github.com/texstudio-org/texstudio/wiki/Compiling):
  ```sh
  apt update && apt install -y cmake-qt-gui qt6-base-dev
  ```
- [A Fast Guide on Writing LaTeX with LaTeX Workshop in VS Code](https://mathjiajia.github.io/vscode-and-latex/)
- Bibliography helpers (see `hints.txt`): `bibtexsearch.com`, `ottobib.com`
