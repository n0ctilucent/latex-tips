# Research Papers & Technical White Papers

House conventions, layout patterns, and real-world LaTeX gotchas for authoring two-column research white papers and journal articles.

For a ready-to-compile starter file implementing all patterns below, see [`templates/two-column-whitepaper/whitepaper.tex`](../templates/two-column-whitepaper/whitepaper.tex).

---

## 1. Choosing a Document Class

### Generic Two-Column Research White Paper
For lab white papers, preprints, and internal architecture documents, use the standard `article` class in two-column mode:

```latex
\documentclass[10pt, twocolumn, letterpaper]{article}
```

Pair it with `geometry` for comfortable academic margins and explicit `headheight` (preventing `fancyhdr` warnings):

```latex
\usepackage[
    top=0.85in,
    bottom=0.85in,
    left=0.72in,
    right=0.72in,
    columnsep=0.25in,
    headheight=19pt,
    headsep=14pt,
    footskip=24pt
]{geometry}
\raggedbottom
```

> **Why `\raggedbottom`?** In two-column layouts containing tall code boxes or floats, LaTeX's default `\flushbottom` stretches vertical whitespace between paragraphs and section headings to fill a column (producing `Underfull \vbox (badness 10000)`). `\raggedbottom` keeps vertical spacing tight and natural.

### Formal Publisher Classes
For peer-reviewed submissions, switch to the target venue's official class instead of generic `article`:

- **IEEE:** `\documentclass[conference]{IEEEtran}` or `\documentclass[journal]{IEEEtran}`
- **ACM:** `\documentclass[sigconf]{acmart}`
- **Elsevier:** `\documentclass[5p]{elsarticle}`

---

## 2. Full-Width Title & Abstract in Two-Column Mode

Wrap the title banner, author/metadata block, and abstract inside `\twocolumn[{ ... }]` so they span both columns at the top of page 1 before breaking into two columns:

```latex
\twocolumn[{
\begin{@twocolumnfalse}
    \begin{center}
        {\normalsize\scshape\color{darkblue} Lab Technical White Paper}\\[6pt]
        {\LARGE\bfseries Your Paper Title\par}\vspace{10pt}
        {\normalsize\bfseries Author Name(s)}\\[3pt]
        {\small\color{medgray} Affiliation \quad $\cdot$ \quad Date \quad $\cdot$ \quad Status}
    \end{center}
    \vspace{4pt}
    \noindent\color{darkblue}\rule{\linewidth}{0.8pt}\color{black}
    \begin{quote}
        \small
        \noindent\textbf{Abstract---}Your concise summary here.
        \par\vspace{4pt}
        \noindent\textbf{Keywords:} Keyword 1, Keyword 2, Keyword 3.
    \end{quote}
    \noindent\color{lightgray}\rule{\linewidth}{0.5pt}\color{black}
    \vspace{10pt}
\end{@twocolumnfalse}
}]
```

> **Critical Gotcha — Always Brace `\twocolumn[{ ... }]`:**
> Never omit the extra curly braces `{ ... }` inside `\twocolumn[...]`. If anything inside the optional argument contains square brackets—such as `\\[6pt]` or `\begin{foo}[opt]`—TeX will treat the first `]` as the end of `\twocolumn[...]` and fail with `Argument of \@icentercr has an extra }` or `\begin{document} ended by \end{@twocolumnfalse}`.

Use `\usepackage{balance}` and place `\balance` right before `\end{document}` so the final page's two columns end at matching heights.

---

## 3. Draft Watermark (`draftwatermark` v3.x Breaking Change)

Older templates (circa 2021, `draftwatermark` v1.x/v2.x) used `\SetWatermarkScale{5.1}`. In **`draftwatermark` v3.x** (TeX Live 2024/2025+), default font sizing changed to `0.25\paperwidth`, so `scale=5.1` enlarges `DRAFT` roughly 5× off the page.

Use these settings on modern TeX Live installations:

```latex
\usepackage{draftwatermark}
\SetWatermarkText{DRAFT}
\SetWatermarkScale{1.0}
\SetWatermarkLightness{0.88}
```

When publishing a final camera-ready version, pass the `final` option (`\usepackage[final]{draftwatermark}`) or comment out the package to suppress the watermark cleanly without touching any other code.

---

## 4. Handling Figures, Tables, and Equations

- **Single-column floats:** Standard `\begin{figure}` and `\begin{table}` fit within one column. Size graphics relative to the column width with `\includegraphics[width=\linewidth]{...}`.
- **Full-width floats:** Use starred environments (`\begin{figure*}[t]` and `\begin{table*}[t]`) for wide architecture diagrams (e.g., TikZ) and multi-column tables (`booktabs` + `tabularx` with `\textwidth`). Keep in mind that LaTeX places starred floats at the top of the **next** page by default.
- **Diagrams:** Prefer vector TikZ diagrams or exported PDF/SVG-to-PDF figures over ASCII art blocks (UTF-8 box-drawing characters fail under `pdflatex` and scale poorly).
- **Tables:** Use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) instead of vertical rules, and `tabularx` with `>{\raggedright\arraybackslash}X` columns so cell text wraps cleanly without overfull boxes.
- **Long equations:** Split wide formulas across lines using `amsmath` environments (`align`, `multline`) to prevent column margin overflow.

---

## 5. Code Listings & Inline Paths/Identifiers

### Prefer `tcolorbox` + `listings` Over `minted`
Using `listings` inside `tcolorbox` produces clean, publication-grade code boxes **without** requiring `--shell-escape` or an external Python `pygments` installation. This keeps local builds and CI portable.

### JSON `listings` Gotchas
1. **Do not enable `morecomment=[l]{//}` for JSON.** Standard JSON has no `//` comments, and adding `//` causes URLs like `POST http://10.10.12.90:11434/v1/systemone` to render everything after `http:` as an italicized comment.
2. **Set `breakatwhitespace=true`** in `\lstset{...}` so wrapped strings do not orphan trailing punctuation (like `?"`) onto a new line.

### Wrapping Long Endpoints, Paths, and Dotted Identifiers
Narrow two-column text easily triggers ugly `Underfull \hbox` warnings on long monospace strings like `/v1/chat/completions` or `agents.defaults.decisionModel`:

- Use `\PassOptionsToPackage{hyphens}{url}` before `\usepackage{hyperref}` and define a helper macro `\newcommand{\cpath}[1]{{\small\nolinkurl{#1}}}` plus `\emergencystretch=1.5em`.
- **Avoid `xurl` for technical identifiers:** `xurl` breaks mid-word between arbitrary letters (e.g., `/v1/syst` + `emone`). Standard `url` with `hyphens` breaks cleanly only at punctuation (`/`, `.`, `:`, `-`).

---

## 6. Preamble Hygiene Checklist

- **Use `\input{preamble}`, not `\include{preamble}`:** `\include` is only valid after `\begin{document}` and forces a page break; modular preambles must use `\input`.
- **Load `hyperref` last** (after `xcolor`, `fancyhdr`, `tcolorbox`, `authblk`, `titlesec`, etc.) so hyperlink hooks patch all packages correctly.
- **Avoid `\scshape\bfseries` with `lmodern`:** Latin Modern has no bold small-caps font shape (`T1/lmr/bx/sc` warning). Use `\scshape` alone or a sans-serif uppercase eyebrow instead.
- **Avoid duplicate package/color declarations:** Load `xcolor` once (with `[table]` if using `\rowcolors`) and define house colors once.
- **Email links:** Always use `mailto:` (not `emailto:`) inside `\href{mailto:...}{...}`.

---

## 7. Build, Clean, and Visual Verification Workflow

Always compile multi-pass with `latexmk` and inspect the rendered PDF pages visually—especially for two-column float placement, watermark scaling, and code wrapping:

```bash
# 1. Compile (runs pdflatex + bibtex as many times as needed)
latexmk -pdf -file-line-error -interaction=nonstopmode paper.tex

# 2. Check logs for warnings or box overflows
grep -E "Warning|Overfull|Underfull|Error" paper.log

# 3. Render every page to PNG for quick visual inspection
pdftoppm -png -r 150 paper.pdf /tmp/page

# 4. Clean auxiliary files while keeping the compiled PDF
latexmk -c paper.tex
```

### Recommended `.gitignore` for Paper Repos

```gitignore
*.aux
*.bbl
*.bcf
*.blg
*.fdb_latexmk
*.fls
*.glo
*.gls
*.idx
*.ilg
*.ind
*.lof
*.log
*.lot
*.nav
*.out
*.run.xml
*.snm
*.synctex.gz
*.toc
*.vrb
*.xdv
_minted*/
build/
.DS_Store
```
