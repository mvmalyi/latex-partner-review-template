---
name: partner-review-copy
description: "Prepare an annotated LaTeX partner-review copy of an academic manuscript using partnerreview.sty for industry confidentiality approval, ethics or legal sign-off, or co-author review. Use when setting up a review-copy wrapper, triaging disclosures into highlights and margin notes, tailoring the front-page review guide, or verifying clean-mode pagination parity."
---

# Partner Review Copy

Prepare a self-contained, partner-ready review PDF of an existing LaTeX manuscript using `partnerreview.sty`. Preserve the host manuscript's exact text block, wording, equations, figures, tables, and citation numbering while adding a clickable front-page review guide, an auto-stacked right-hand comment rail, and clean-page-skipping PDF navigation.

## Core Principles

- **Non-destructive workflow:** Never alter the author's clean submission draft unless explicitly asked. Place the review copy in an isolated subfolder inside the manuscript repository (such as `partner-review/` with `root=../`) or on a dedicated Git branch, and add review markup around existing manuscript text without rewriting prose, numbers, or citation keys.
- **Anti-highlight-fatigue triage:** Highlight only genuinely new disclosures, sensitive partner details, verbatim internal labels, or institutional statements. Leave pure methodology, equations, general literature background, robustness checks, and repeated recaps unhighlighted so reviewers can skip clean pages using the **Prev** / **Next** header buttons.
- **One primary ID per disclosure:** Assign a single primary `id=` at the substantive location (such as the main results table or primary section). On earlier previews (such as the Abstract) or later mentions, pass `ref=<primary-id>` (producing a `see R-xx` card) or `ref=<primary-id>, nomargin` (silent inline shading) so the navigation index stays compact and free of duplicate numbers.
- **Exact citation and pagination parity:** Never place `\cite{...}` in `front-page.tex` or inside title-page margin notes, because numbered bibliography styles (`unsrt`, IEEE, numeric) would shift citation order relative to the clean draft. Always verify exact body-page parity using `[clean]` mode.

## Workflow

### 1. Orient and Confirm Review Scope

Inspect the user's manuscript directory (`main.tex`, preamble, bibliography, external figures/tables, and any partner/governance brief supplied in the prompt). Confirm or infer:

- **Workspace layout:** Subfolder drop-in inside an existing manuscript repository (recommended: copy `partnerreview.sty`, `main.tex`, `front-page.tex`, and `latexmkrc` into `partner-review/` and load with `root=../`), or in-place branch annotation (omit `root=`).
- **Review metadata:** Recipient organisation (`\ReviewRecipient`), cover-note greeting (`\ReviewGreeting`), manuscript title (`\ReviewManuscriptTitle`), author list (`\ReviewAuthors`), corresponding contact (`\ReviewCorresponding`), target venue (`\ReviewTargetVenue`), draft version (`\ReviewVersion`), and badge prefix (`prefix=R-` by default, customisable to `P-`, `C-`, or any project tag).
- **Review focus and categories:** Use the three built-in categories (`decision`, `context` / `boundary`, `statement`) by default, or customise/add categories with `\ConfigureReviewCategory` and `\DefineReviewCategory` for ethics/IRB, legal/IP, or supervisor reviews.
- **Exclusion or scope checklist:** Identify what the manuscript explicitly excludes (such as site names, serial IDs, financial KPIs, raw logs, or patient identifiers) for the front-page assurance panel.

### 2. Configure the Wrapper (`main.tex`)

1. **Keep the host preamble intact:** Import `\input{../preamble}` or retain the host manuscript's class, margins, font, maths, caption, and table packages verbatim. If `main.tex` uses `\href` or `\hypersetup`, ensure `hyperref` is loaded in the host preamble so `[clean]` mode compiles cleanly without relying on `partnerreview.sty` to load it.
2. **Load `partnerreview` near the end of the preamble** (after `geometry`, fonts, `tabularx`, `caption`, `natbib`/`cite`, `rotating`, and `hyperref` to avoid option clashes):
   ```latex
   \usepackage[prefix=R-, root=../]{partnerreview}
   ```
   Available package options: `prefix=<str>` (default `R-`), `railwidth=<dim>` (`66mm`), `railgap=<dim>` (`7mm`), `railouter=<dim>` (`10mm`), `root=<path>` (wires `\graphicspath`, `\input@path`, local `.bst` styles, and `.bib` files while keeping `main.bbl` isolated in the review folder), and `clean` (transparent submission-mode pass-through).
3. **Optional category customisation** (preamble, after loading `partnerreview`):
   ```latex
   \ConfigureReviewCategory{decision}{label=Sign-Off, stat=Sign-offs required}
   \DefineReviewCategory{ethics}{Ethics}{Ethics checks}{EDE9FE}{F5F3FF}{6D28D9}{%
     \textbf{Ethics / IRB:} protocol numbers, consent scope, or governance notes.%
   }
   ```
   Available `\ConfigureReviewCategory` keys: `label`, `stat`, `legend`, `bg`, `block`, and `accent` (6-digit uppercase hex without `#`).
4. **Set metadata macros** before `\begin{document}`: `\ReviewTitle`, `\ReviewManuscriptTitle`, `\ReviewRecipient`, `\ReviewGreeting`, `\ReviewTargetVenue`, `\ReviewAuthors`, `\ReviewCorresponding`, `\ReviewVersion`, and optionally `\ReviewStatusLabel` and `\ReviewDate` (defaults to the compile date).
5. **Structure the document body:**
   ```latex
   \begin{document}
   \IncludeReviewFrontMatter{front-page}
   \StartManuscriptBody
   % Paste the original manuscript body unchanged below this line
   ```
   `partnerreview.sty` handles A4, US Letter, single-column, and `twocolumn` host manuscripts automatically (temporarily switching `twocolumn` drafts to single-column for `G1`–`G2+` and restoring `twocolumn` at `\StartManuscriptBody`, while keeping the navigation bar visible on `\thispagestyle{empty}` title pages).

### 3. Triage Manuscript Disclosures

Read the manuscript end to end before adding markup, and build a concise mental map of every disclosure to assign clean, stable `id=` keys (for example `coauthor-partner`, `summary-table`, `verbatim-codes`, `credit-roles`):

| Category | Default command | Use when marking |
| --- | --- | --- |
| `decision` (Warm Amber) | `\hlcheck` / `hlblock{decision}` / `hlfloat{decision}` | Newly disclosed aggregate numbers, partner-specific dates or counts, verbatim internal codes or classifications, staff consultations, or key figures/tables requiring explicit sign-off. |
| `context` (Steel Blue; alias `boundary`) | `\hlcontext` (or `\hlboundary`) | Anonymisation scope, pooling rules, benchmark boundaries, or neutral contextual framing shown for reassurance rather than commercial sensitivity. |
| `statement` (Forest Green) | `\hlstatement` | Partner co-author names and affiliations, Acknowledgements, Data Availability, Competing Interest, Funding, and CRediT authorship statements. |
| Custom `<cat>` | `\hlreview[opts]{<cat>}{text}` | Any extra category registered via `\DefineReviewCategory`. |

**What to leave unhighlighted:** Standard mathematical derivations, generic methodology descriptions, literature-review benchmarks already in the public domain, sensitivity analyses containing no new partner disclosures, and repetitive conclusion recaps.

### 4. Apply Highlight Markup Safely

Use the smallest wrapper that fits the passage:

| Command / environment | Purpose |
| --- | --- |
| `\hlcheck[opts]{text}`, `\hlcontext[opts]{text}`, `\hlstatement[opts]{text}` | Inline shading for phrases, numbers, or short clauses in the three default categories. |
| `\hlreview[opts]{cat}{text}` | Inline shading targeting any built-in or user-defined category. |
| `\hlmark[opts]{cat}` | Uncoloured anchor that places a margin card without shading text (useful beside equations or headings). |
| `\begin{hlblock}[opts]{cat} ... \end{hlblock}` | Breakable tinted box for multi-sentence passages or back-matter statements; renders dashed split borders and aligns `(continued)` badges beside the resumed block even below top floats. |
| `\begin{hlfloat}[opts]{cat} ... \end{hlfloat}` | Unbreakable tinted frame placed **inside** `figure`, `table`, `sidewaystable`, or `sidewaysfigure` while preserving `\linewidth`. Rotated floats are auto-detected and pin an upright card at the top of the right rail. |
| `\hlitem[opts]{cat}{text}` | Shaded `enumerate` or `itemize` entry preserving automatic list numbering inside the tinted box. |

**Key-value options (`[opts]`):** Always wrap option values containing commas, `=`, or `]` in braces (`note={Confirms site, region, and vendor omission.}`).

- `id=<key>`: Unique semantic identifier for primary highlights (enables clickable Page G2 rows and `\reviewref[Label]{<key>}`). Never reuse an `id` twice.
- `note={...}`: Optional 1–2 sentence context explanation on the margin card.
- `ask={...}`: Optional bold **Check:** question phrased so a reviewer can answer directly by email quoting the badge ID (for example `Confirm whether these internal codes may appear verbatim.`). Omit both `note=` and `ask=` when colour alone suffices to render a compact badge-only strip.
- `summary={...}`: Concise one-line description for the auto-generated Page G2 index (falls back to `note=`, then `ask=`, then a neutral label). Provide `summary=` whenever `note=` is omitted or verbose.
- `loc={...}`: Explicit location label for Page G2 (overrides auto-detected `Title page`, `Abstract`, `Sec. X.Y`, `Fig. N`, or `Table N`). Always pass `loc=` inside unnumbered `\section*{...}` blocks (such as `loc={Statements}` or `loc={CRediT}`).
- `ref=<existing-id>`: Secondary pointer (`see R-xx`) reusing an earlier or later primary badge without incrementing the sequence counter. Combine with `nomargin` for silent inline shading with no rail card.
- `box`: Renders an unbreakable TikZ inline pill; required inside fragile contexts (`\author`, `\affil`, section headings, or narrow table cells).
- `sideways`: Explicitly forces upright top-of-rail placement if using a custom rotated float environment beyond `sidewaystable`/`sidewaysfigure`.
- `shift=<dim>`: Manual vertical offset for a rail card (rarely needed because the 3-pass engine stacks cards automatically with a 2.8 mm gap and bottom-margin upward packing).

**LaTeX and `soul` safety checklist (pdfLaTeX / Overleaf):**

- Under LuaLaTeX, `partnerreview.sty` automatically activates `lua-ul`, which highlights across maths, citations, and formatting without escaping friction.
- Under pdfLaTeX (default and Overleaf standard), inline highlighting uses `soul`. The package pre-registers `\cite`, `\citep`, `\citet`, `\ref`, `\pageref`, `\eqref`, `\autoref`, `\cref`, `\Cref`, `\emph`, `\textit`, `\textbf`, `\texttt`, `\textsuperscript`, and `\mbox`.
- Inside pdfLaTeX inline highlights, always protect special characters as `{\%}`, `{\&}`, and `{\textendash}`, wrap inline maths or unregistered custom macros in `\mbox{...}` (such as `\mbox{$...$}`), avoid `\footnote{...}` inside the highlighted span, and pass `box` inside `\author`, `\affil`, or headings.
- Always place `\begin{hlfloat}...\end{hlfloat}` **inside** `\begin{figure}...\end{figure}` or `\begin{table}...\end{table}`, never outside the float environment.
- When highlighting an external table or figure imported via `\input{...}`, either copy that file to the same relative path inside the review subfolder (LaTeX searches `./` before `root=../`, shadowing the parent file without modifying it) or paste the float inline inside `partner-review/main.tex` and wrap its inner body in `hlfloat`.

### 5. Tailor the Front Guide (`front-page.tex`)

1. Keep `\ReviewFrontBanner`, `\ReviewMetadataGrid`, and `\ReviewSummaryStrip` at the top of Page G1 so page counts and per-category KPI cards update automatically.
2. Edit the cover note (`reviewcallout`) to orient the reviewer in under a minute: reference the total highlight count dynamically (`\ReviewTotalItems`) rather than hardcoding it, link the 3–5 highest-priority items with clickable `\reviewref[Label]{id}` pointers (which auto-format as `Label (R-xx, p. N)` on pass 2), note what was left unhighlighted, and explain how to reply by email quoting badge IDs.
3. Customise the left assurance box (`What is NOT disclosed in this manuscript`) to list exact exclusions for the specific paper, or rename it to a general review-scope checklist for non-confidentiality reviews. Keep `\ReviewHighlightLegend` in the right equal-height panel so category changes stay synchronised automatically.
4. Keep `\PrintReviewIndex` on Page G2+ for zero-drift automatic indexing. Switch to manual `reviewindextable` + `\reviewindexrow{id}{Location}{Summary}` only when the author explicitly asks for custom grouping or manual ordering; `partnerreview.sty` emits compile-time warnings if any primary `id` is missing or unknown.

### 6. Compile, Verify Parity, and Visually Inspect

1. **Compile review mode** from the review directory:
   ```bash
   latexmk
   ```
   Always use multi-pass compilation (`latexmk`, or at least three passes with BibTeX) rather than a single `pdflatex` invocation so `.aux` badges, forward `ref=` pointers, `zref` rail coordinates, `xltabular` widths, and equal-height panels converge cleanly. (Use `latexmk -lualatex main.tex` if the host manuscript requires LuaLaTeX; `latexmkrc` allows up to 6 passes and runs BibTeX automatically.)
2. **Audit the LaTeX log:** Confirm exit code `0`, zero errors, zero undefined references or citations, zero `??` badge codes or `?` page numbers, zero duplicate-ID or manual-index warnings, and zero overfull `\hbox` warnings.
3. **Verify `[clean]` mode pagination parity:** Compile once with `clean` enabled (either by temporarily passing `clean` to `\usepackage[clean,...]{partnerreview}` or via a scratch wrapper containing `\PassOptionsToPackage{clean}{partnerreview}\input{main}`) and verify that:
   - `[clean]` compiles with zero errors and zero warnings;
   - the clean PDF page count equals the exact number of manuscript body pages in the review PDF (excluding `G1`–`G2+`); and
   - section breaks, float pages, and bibliography numbering match identically.
4. **Visual QA of the rendered PDF:** Inspect Page G1 (metadata alignment, KPI totals, balanced bottom panels), Page G2+ (no clipped index rows or `??` links), title page and body highlights, any split `hlblock` (confirming dashed break rules and `(continued)` alignment beneath top floats), dense multi-card pages (confirming zero card overlap or bottom-margin clipping), wrapped figures/tables, and unhighlighted pages (confirming `No highlights on this page` pill and **Prev** / **Next** skipping).
5. **Clean temporary artefacts** (`latexmk -c`) before committing or handing the compiled PDF to the author.
