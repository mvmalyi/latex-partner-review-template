# LaTeX Partner Review Template

[![Build Demo PDF](https://github.com/mvmalyi/latex-partner-review-template/actions/workflows/build-demo.yml/badge.svg)](https://github.com/mvmalyi/latex-partner-review-template/actions/workflows/build-demo.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-0369A1.svg)](LICENSE)
[![LaTeX: pdfLaTeX & LuaLaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX%20%26%20LuaLaTeX-15803D.svg)](partnerreview.sty)
[![Demo PDF](https://img.shields.io/badge/Demo%20PDF-11%20pages-B45309.svg)](docs/demo.pdf)

A standalone LaTeX package (`partnerreview.sty`), drop-in manuscript wrapper, and portable AI agent skill for sharing annotated pre-submission manuscripts with industry partners, ethics committees, legal teams, or co-authors. Keep your existing manuscript's exact text width, line breaks, float placement, and citation numbering intact while adding a clickable front-page review guide, an auto-stacked right-hand comment rail, and clean-page-skipping **Prev** / **Next** PDF navigation.

**[View the compiled 11-page interactive demo PDF (`docs/demo.pdf`)](docs/demo.pdf)**

---

## Visual Preview

<table>
  <tr>
    <td width="50%" align="center">
      <a href="docs/previews/01-cover-guide.png"><img src="docs/previews/01-cover-guide.png" alt="Review Guide Cover Page (G1)" width="100%"></a><br>
      <sub><b>Page G1:</b> Cover note, dynamic KPI summary strip, exclusion checklist, and colour legend.</sub>
    </td>
    <td width="50%" align="center">
      <a href="docs/previews/02-navigation-index.png"><img src="docs/previews/02-navigation-index.png" alt="Clickable Navigation Index (G2)" width="100%"></a><br>
      <sub><b>Page G2:</b> Auto-generated clickable navigation index with two-way round-trip badge links.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <a href="docs/previews/03-inline-and-list.png"><img src="docs/previews/03-inline-and-list.png" alt="Inline Highlights, Badge-Only Strip, and List Item" width="100%"></a><br>
      <sub><b>Body page:</b> Inline shading, optional badge-only strips, secondary <code>see R-xx</code> pointers, and shaded list items.</sub>
    </td>
    <td width="50%" align="center">
      <a href="docs/previews/04-floats-and-stacking.png"><img src="docs/previews/04-floats-and-stacking.png" alt="Float Wrapping, Aligned Continuation Pill, and Auto-Stacking Rail" width="100%"></a><br>
      <sub><b>Floats &amp; rail:</b> Wrapped external TikZ figure, aligned <code>(continued)</code> pill below top floats, and auto-stacked margin cards.</sub>
    </td>
  </tr>
</table>

---

## Why Use This Template?

- **Exact host layout preservation:** `partnerreview.sty` reads your manuscript's active paper size, margins, and column layout (A4, US Letter, single- or two-column) and expands only the outer right margin to hold the comment rail, leaving `\textwidth`, `\textheight`, equations, tables, and line breaks untouched.
- **One-flag Clean Mode (`[clean]`):** Passing `\usepackage[clean]{partnerreview}` turns every highlight, wrapper, and front guide transparent without editing a single line of body markup, letting you verify exact page-count parity against your clean submission draft.
- **Built for busy reviewers:** Unhighlighted pages carry a muted *No highlights on this page* pill and are skipped automatically by the top-right **Prev** / **Next** header buttons; every margin badge jumps back to its exact row in the Page G2 index.
- **Zero-drift automatic indexing:** `\PrintReviewIndex` compiles Page G2+ automatically from primary body highlights (with an optional manual `reviewindextable` override that warns on missing or unknown IDs).
- **Collision-free margin rail:** A three-pass `zref-savepos` shipout renderer stacks close cards cleanly, packs bottom-of-page clusters upward to prevent margin clipping, aligns `(continued)` pills directly beside resumed multi-page blocks below top floats, and keeps cards upright beside rotated `sidewaystable` / `sidewaysfigure` floats.
- **Standard TeX Live and Overleaf ready:** Uses `soul` under pdfLaTeX (zero `--shell-escape`, zero non-standard fonts) and switches automatically to `lua-ul` under LuaLaTeX for friction-free inline highlighting across maths and nested macros.
- **Manual or AI-assisted authoring:** Annotate passages by hand with familiar LaTeX macros, or delegate setup, disclosure triage, and parity checks to an AI agent using the bundled [`.agents/skills/partner-review-copy/SKILL.md`](.agents/skills/partner-review-copy/SKILL.md) skill.

---

## Quick Start

### Option A: Compile the Demo Locally

```bash
git clone https://github.com/mvmalyi/latex-partner-review-template.git
cd latex-partner-review-template
latexmk
```

The bundled [`latexmkrc`](latexmkrc) runs BibTeX and up to six passes automatically until badges, summary KPI cards, `zref` rail coordinates, and clickable navigation links converge. To compile with LuaLaTeX instead (enabling `lua-ul` inline highlights), run:

```bash
latexmk -lualatex main.tex
```

### Option B: Apply to Your Existing LaTeX Manuscript (Recommended)

Keep your clean submission manuscript completely untouched by placing the review wrapper in a subfolder inside your paper repository:

1. Copy the four core files into a subfolder (for example `partner-review/`): `partnerreview.sty`, `main.tex`, `front-page.tex`, and `latexmkrc`.
2. In `partner-review/main.tex`, replace the demo host preamble with `\input{../preamble}` (or your manuscript's preamble packages) and load `partnerreview` near the end of the preamble with `root=../`:
   ```latex
   \usepackage[prefix=R-, root=../]{partnerreview}
   ```
   Setting `root=../` automatically resolves figures (`\graphicspath`), `\input` files, local `.bst` styles, and `.bib` databases from the parent directory while keeping compiled auxiliary and `.bbl` files isolated inside `partner-review/`.
3. Update the article-style review metadata variables in `partner-review/main.tex` (`\ReviewTitle`, `\ReviewManuscriptTitle`, `\ReviewRecipient`, `\ReviewGreeting`, `\ReviewTargetVenue`, `\ReviewAuthors`, `\ReviewCorresponding`, `\ReviewVersion`) and tailor the cover note and exclusion checklist in `partner-review/front-page.tex`.
4. Paste your manuscript body (between `\begin{document}` and `\end{document}`) below `\StartManuscriptBody`, then wrap only review-worthy disclosures using the commands below (manually or with the bundled AI skill).
5. Run `latexmk` inside `partner-review/`. Before sharing, verify exact pagination parity by compiling once with `\usepackage[clean, root=../]{partnerreview}` and confirming that the clean page count matches your review copy's manuscript pages (excluding `G1`–`G2+`).

### Option C: Overleaf

Upload the repository ZIP (or the four core files alongside your manuscript) directly to Overleaf and set `main.tex` as the main document. Overleaf's default `pdfLaTeX` compiler builds the full review copy out of the box with no custom fonts or shell escape; switching the project compiler to `LuaLaTeX` automatically activates `lua-ul`.

---

## Command and Option Reference

### Package Options (`\usepackage[...]{partnerreview}`)

| Option | Default | Purpose |
| --- | --- | --- |
| `prefix=<str>` | `R-` | Sequential badge prefix (produces `R-01`, `R-02`, or custom tags such as `P-01`, `C-01`). |
| `root=<path>` | *(empty)* | Parent manuscript path (such as `root=../`); resolves figures, `\input`, `.bib`, and local `.bst` files automatically. |
| `railwidth=<dim>` | `66mm` | Width of the right-hand comment rail. |
| `railgap=<dim>` | `7mm` | Horizontal gap between the manuscript text block and margin cards. |
| `railouter=<dim>` | `10mm` | Outer page margin beyond the comment rail. |
| `clean` | `false` | Disables all highlights, margin cards, rail geometry, and front pages transparently for parity checks or final submission. |

### Highlight Commands and Environments

| Command / environment | Purpose |
| --- | --- |
| `\hlcheck[opts]{text}` | Inline highlight in the **Decision** category (warm amber) for figures, verbatim codes, or wording needing sign-off. |
| `\hlcontext[opts]{text}` | Inline highlight in the **Context** category (steel blue; alias `\hlboundary`) for anonymisation scope or neutral framing. |
| `\hlstatement[opts]{text}` | Inline highlight in the **Statement** category (forest green) for affiliations, acknowledgements, data availability, and CRediT roles. |
| `\hlreview[opts]{cat}{text}` | Generic inline highlight targeting any built-in or user-defined category registered via `\DefineReviewCategory`. |
| `\hlmark[opts]{cat}` | Uncoloured anchor placing a margin card beside equations, headings, or lines without shading text. |
| `\begin{hlblock}[opts]{cat} ... \end{hlblock}` | Breakable tinted box for multi-sentence passages; draws dashed split rules and aligns `(continued)` pills beside resumed fragments. |
| `\begin{hlfloat}[opts]{cat} ... \end{hlfloat}` | Unbreakable wrapper placed **inside** `figure`, `table`, `sidewaystable`, or `sidewaysfigure` while preserving `\linewidth`. |
| `\hlitem[opts]{cat}{text}` | Shaded `enumerate` or `itemize` entry preserving automatic list numbering inside the box. |

### Highlight Key-Value Options (`[opts]`)

Wrap values containing commas, `=`, or `]` in braces (for example `note={Omits site, region, and vendor names.}`).

| Key | Purpose |
| --- | --- |
| `id=<key>` | Unique semantic identifier for primary highlights (enables clickable Page G2 links and `\reviewref[Label]{<key>}`). |
| `note={...}`, `ask={...}` | Optional margin-card context note and bold **Check:** confirmation prompt; omit both for a compact badge-only strip. |
| `summary={...}`, `loc={...}` | Optional custom index summary and location label for Page G2 (overrides auto-detected `Title page`, `Abstract`, `Sec.`, `Fig.`, or `Table`). |
| `ref=<id>`, `nomargin` | Secondary pointer (`see R-xx`) reusing an existing badge without incrementing the counter; add `nomargin` for silent inline shading. |
| `box` | Unbreakable inline pill required inside fragile contexts (`\author`, `\affil`, section headings, or narrow table cells). |
| `sideways`, `shift=<dim>` | Forces upright top-of-rail placement on custom rotated floats (`sidewaystable`/`sidewaysfigure` auto-detect) or nudges a card manually. |

### Minimal Annotation Examples

```latex
% Inline approval check with optional margin card and check prompt
\hlcheck[id=sample-window,
  note={Reports the pooled cohort size and observation window.},
  ask={Confirm that the pooled span may be disclosed.}]{100~units (2021 to 2025)}

% Secondary reference earlier in the Abstract (creates `see R-xx`, no duplicate index row)
\hlcheck[ref=sample-window, nomargin]{100~units}

% Fragile context inside \author or \affil
\author[2]{\hlstatement[id=coauthor, box, ask={Confirm co-author listing.}]{Pat Partner}}

% Wrapping an entire table or figure (always place hlfloat INSIDE table/figure)
\begin{table}[!htbp]
  \begin{hlfloat}[id=summary-tab, ask={Confirm aggregate counts.}]{decision}
    \caption{Aggregate summary table.}
    ...
  \end{hlfloat}
\end{table}
```

### Customising or Adding Review Categories

Rename default categories or add domain-specific tiers (such as Ethics/IRB or Legal/IP) in the preamble right after loading `partnerreview`:

```latex
\ConfigureReviewCategory{decision}{label=Sign-Off, stat=Sign-offs required}

\DefineReviewCategory{ethics}{Ethics}{Ethics checks}{EDE9FE}{F5F3FF}{6D28D9}{%
  \textbf{Ethics / IRB:} protocol numbers, consent scope, or data governance notes.%
}
```

> **pdfLaTeX (`soul`) tip:** Common macros (`\cite`, `\ref`, `\eqref`, `\emph`, `\textbf`, `\texttt`, `\mbox`) are pre-registered for pdfLaTeX inline highlights. Protect special characters as `{\%}`, `{\&}`, and `{\textendash}`, wrap inline maths in `\mbox{$...$}`, and pass `box` inside `\author` or `\affil`. Under LuaLaTeX (`latexmk -lualatex`), `lua-ul` handles inline maths and macros automatically.

---

## Agentic AI Workflow (Bundled Skill)

This repository includes a portable Agent Skills specification at [`.agents/skills/partner-review-copy/SKILL.md`](.agents/skills/partner-review-copy/SKILL.md) compatible with **Antigravity**, **Claude Code**, **Codex**, **Cursor**, and other skill-aware coding agents.

### What the Skill Guides an Agent to Do

- Set up an isolated `partner-review/` subfolder (`root=../`) without touching your clean submission draft.
- Read the manuscript end to end and triage disclosures cleanly so reviewers see only genuine sign-off items and avoid highlight fatigue.
- Deduplicate repeated mentions (`id=` at the primary location, `ref=` / `nomargin` on previews and recaps).
- Apply `soul`-safe escaping, fragile `box` flags, `hlfloat` placement, and `./`-first local file shadowing for external tables.
- Tailor `front-page.tex` with dynamic `\ReviewTotalItems` and clickable `\reviewref` pointers, then compile and verify exact `[clean]`-mode pagination parity plus visual QA.

### How to Use It

1. Copy `.agents/skills/partner-review-copy/` into your manuscript repository's `.agents/skills/` folder (or your global user skills directory), or reference `.agents/skills/partner-review-copy/SKILL.md` directly in your chat prompt.
2. Invoke your agent with a brief such as:
   > Use the `partner-review-copy` skill to create a partner review copy of our manuscript inside `partner-review/` for Example Industry Partner (target journal: Target Journal Name, badge prefix `R-`). Keep the original draft untouched, highlight only newly disclosed partner figures, verbatim internal codes, and institutional statements, compile with `latexmk`, and verify clean-mode pagination parity.

---

## Repository Structure

```text
latex-partner-review-template/
├── partnerreview.sty              # Standalone parametric LaTeX3 package
├── main.tex                       # Drop-in wrapper & interactive 11-page showcase
├── front-page.tex                 # Customisable cover guide (G1) & auto index (G2+)
├── latexmkrc                      # Multi-pass latexmk & BibTeX configuration
├── assets/                        # Clean-room synthetic placeholder demo assets
│   ├── fig_workflow.tex           # External TikZ diagram wrapped in hlfloat
│   ├── tab_summary.tex            # Aggregate summary table (\linewidth parity check)
│   ├── tab_codes.tex              # Portrait verbatim-code sign-off table
│   └── sample_references.bib      # Synthetic placeholder bibliography
├── docs/                          # Compiled showcase PDF & README preview images
│   ├── demo.pdf                   # Interactive 11-page compiled demo
│   └── previews/                  # Bordered 150-DPI PNG previews (G1, G2, p. 1, p. 4)
├── .agents/skills/partner-review-copy/
│   └── SKILL.md                   # Portable agentic AI skill
├── .github/workflows/
│   └── build-demo.yml             # CI verifying pdfLaTeX, [clean] parity, and LuaLaTeX
├── CITATION.cff                   # GitHub citation metadata
└── LICENSE                        # MIT Licence
```

---

## Citation and Licence

If this template or bundled skill helps you prepare a partner, ethics, or co-author review copy, please cite it using GitHub's **Cite this repository** button (backed by [`CITATION.cff`](CITATION.cff)) or the BibTeX entry below:

```bibtex
@software{malyi2026partnerreview,
  author  = {Malyi, Max},
  title   = {LaTeX Partner Review Template},
  year    = {2026},
  version = {0.1.0},
  url     = {https://github.com/mvmalyi/latex-partner-review-template}
}
```

Released under the [MIT Licence](LICENSE).

---

## Acknowledgements and AI Disclosure

**Acknowledgements:** Warm thanks to Dimitri Mignard and Jonathan Shek for the inspiration behind this template. Dimitri suggested this annotated review-copy approach to make publication sign-offs with industrial partners quicker, and Jonathan's suggestion inspired the clickable PDF navigation buttons that skip straight to the next highlighted comment.

**AI Disclosure:** Google's Gemini 4 Neon supported the development of this template and its organised repository.
