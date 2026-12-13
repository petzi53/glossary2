# AGENTS.md — glossary2

Project-specific context for `glossary2`, a community-maintained fork of the R
package `glossary` (https://github.com/debruine/glossary) by Lisa DeBruine.

**glossary2** adds glossaries to Markdown/Quarto documents by tagging individual
terms with popup or linked definitions. The fork addresses critical bugs
(especially term-matching) while maintaining full attribution to the original
author and respecting the CC BY 4.0 license.

## Package layout

- `R/` — one file per feature area:
  - `glossary.R` — main `glossary()` function + `glossary_add_to_table()` helper
  - `glossary_add.R` — `glossary_add()` to append a term/definition to a YAML file
  - `glossary_options.R` — `glossary_options()`, `glossary_reset()`,
    `glossary_path()`, `glossary_popup()`, `glossary_persistent()`
  - `glossary_style.R` — `glossary_style()` CSS generation
  - `glossary_table.R` — `glossary_table()` to render collected terms
  - `glossary_load_all.R` — `glossary_load_all()` to bulk-load a glossary file
  - `add_to_quarto.R` — `add_to_quarto()` scaffolds a Quarto book for a
    persistent glossary (copies YAML/CSS, edits `_setup.R`/`.Rprofile`)
  - `zzz.R` — `.onLoad()` sets default options
- `tests/testthat/` — one `test-{name}.R` per `R/{name}.R` file, testthat
  edition 3
- `inst/glossary.yml` — bundled example glossary used in package examples/tests
  (includes deliberately tricky terms, e.g. "alpha" vs "alpha (graphics)",
  "API" vs "Capital income", to guard against substring-matching bugs)
- `vignettes/glossary.yml` — a separate, smaller example glossary used only by
  `vignettes/glossary.Rmd`; not the same file as `inst/glossary.yml`
- `vignettes/glossary.Rmd` — the shipped package vignette
- `vignettes/fork-notes.Rmd` — vignette on the differences from the upstream package

## Glossary YAML schema

Plain YAML mapping of term -> definition (definitions are pipe-block strings,
markdown allowed):

```yaml
alpha: |
  The threshold chosen in Neyman-Pearson ...

alpha (graphics): |
  A value between 0 and 1 ...
```

Term lookup is case-insensitive but must be an **exact** match after
`trimws(tolower())` on both sides — not substring matching. If two keys differ
only by case, the first one in file order is used (regression test in
`test-glossary.R`). Do not reintroduce `grep()`-based substring matching for
term lookup.

## Current focus

- glossary2 concentrates on rendering `.qmd` to `.html`. PDF/LaTeX output is out
  of scope for now.
- The LaTeX code was removed from `R/` and `tests/` on 2026-12-13. Archived
  copies live in `_archive/`, which is listed in `.Rbuildignore` and
  `.gitignore`:
  - `_archive/R/glossary_latex.R` and `_archive/tests/testthat/test-glossary_latex.R`
  - `_archive/_extensions/` — the Lua shortcode extension
  - `_archive/latex-branches/` — copies of `R/glossary.R`, `R/glossary_table.R`,
    `R/glossary_options.R`, `R/zzz.R` and the two LaTeX-affected tests as they
    were before removal, plus a patch of the combined changes
- Do not reintroduce LaTeX branches (`is_latex()` or `knitr::opts_knit`
  checks) into `R/` or `tests/` without discussing it first.

## Root-level scratch files (not vignettes, not shipped)

- `.posit/assistant/docs/glossary-package-revamped.qmd` (+ `_files/`, `.html`) —
  draft write-up of the grep-matching bug fix; a working note, not documentation
- `.posit/assistant/docs/test-glossary.qmd` — ad hoc manual test of `glossary()`
  in a Quarto doc
- `.posit/assistant/glossary-comparison/test-glossary.qmd` — comparison work
- `test-glossary-pb.qmd` (+ `_files/`, `.html`) — ad hoc test document at the
  repo root

These are working files; treat them as scratch unless told otherwise (don't
polish, document, or ship them).

## Project status (as of 2026-12-13)

Detailed history of the phases lives in the plan files in
`.posit/assistant/plans/`; this section only tracks the current state.

### Done

- Fork metadata and attribution: `DESCRIPTION` (Lisa DeBruine as `aut`/`cph`,
  Peter Baumgartner as `ctb`/`cre`), `README.md`, `FORK_NOTES.md`, `NEWS.md`,
  `CONTRIBUTING.md` (created, not yet committed). License CC BY 4.0 preserved.
- Release `v1.0.1` tagged; repository at https://github.com/petzi53/glossary2.
- Bug fixes in the code: exact term matching (no substring matching), first
  match for case-variant duplicate keys, HTML escaping in `glossary_table()`.
- LaTeX code removed from `R/` and `tests/` (see "Current focus").
- `knitr` moved from `Imports` to `Suggests` in `DESCRIPTION`; it is used only
  by the vignette build and tests.
- pkgdown site and GitHub Actions workflows (CI, codecov) are set up.

### Needs re-verification

- `devtools::check()`: last recorded as clean on 2026-08-21, before the LaTeX
  removal and the `DESCRIPTION` change. Re-run before any release.
- Test suite: after the LaTeX removal all tests pass except `exists` in
  `test-add_to_quarto.R`, which fails in the sandbox because reading a
  `.Rprofile` in a temp directory is blocked. This is an environment issue,
  not a package bug.

### Open

- Contact with Lisa DeBruine: the email to lisa.debruine@glasgow.ac.uk was sent
  (several weeks before 2026-12-13); no reply so far. The status of the GitHub
  issue posted 2026-08-21 is not recorded here.
- Fork-network decision: still deferred. "No response after email" is the
  branch in the decision tree above, so this decision is now due.
- CRAN submission: package prepared, not submitted; timing depends on the
  fork-network decision above.
- glossary-pb README (`/Users/petzi/Documents/Meine-Repos/glossary-pb`): the
  glossary2 instructions are in place. Commit 5694b54 (2026-12-13) fixes the
  `glossary_popup()` call to `glossary2::` and is pushed to `origin/master`.
- `tests/testthat/new.yml` is tracked in git and looks like a stray test
  artifact; decide whether to keep it.

## Conventions

Follow the `r-package-development` and `peter-global` skills for coding
style, testing conventions, and NEWS.md bullet formatting. Notable
project-specific points:
- Roxygen uses markdown (`Roxygen: markdown = TRUE`); re-document with
  `devtools::document()` after any roxygen comment change.
- `Config/testthat/edition: 3`.

## Usage with glossary-pb

Users can load the personal glossary from glossary-pb:

```r
library(glossary2)
glossary_load_all("https://raw.githubusercontent.com/petzi53/glossary-pb/master/glossary.yml")
```

The glossary-pb README already includes this example and links to the glossary2
repository and documentation.
