# ==============================================================================
# latexmk Configuration for LaTeX Partner Review Template
# ==============================================================================
# Running `latexmk` with no arguments compiles main.tex with pdfLaTeX and
# automatically repeats passes until cross-references, zref rail coordinates,
# xltabular index widths, tcolorbox equal-height panels, and BibTeX converge.
#
# To compile with LuaLaTeX instead (enabling lua-ul inline highlights):
#   latexmk -lualatex main.tex

# Default target when invoking `latexmk` without arguments
@default_files = ('main.tex');

# Compile to PDF with pdfLaTeX by default (CLI -lualatex / -xelatex overrides)
$pdf_mode = 1;

# Non-interactive builds with editor-friendly file:line errors and SyncTeX
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';

# Run BibTeX automatically whenever a .bib database is present
$bibtex_use = 1.5;

# Allow up to 6 passes so cold builds converge cleanly across .aux, zref,
# xltabular, tcolorbox equal-height groups, and bibliography references
$max_repeat = 6;

# Extra generated files cleaned by `latexmk -c`
$clean_ext .= ' synctex.gz synctex(busy) bbl run.xml tcbtemp';
