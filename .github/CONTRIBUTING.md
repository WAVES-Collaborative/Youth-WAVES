# Contributing to Youth-WAVES

This outlines how to propose a change to the Youth-WAVES code and documentation 
(this repository). It does not cover joining or contributing data to the Young 
WAVES consortium; for that, please contact the study team. 

We follow the [rOpenSci development guide](https://devguide.ropensci.org/). For
general advice on contributing to R packages, see also the tidyverse
[development contributing guide](https://rstd.io/tidy-contrib) and [code
review principles](https://code-review.tidyverse.org/).

## Scope

Youth-WAVES is the youth (children and adolescents) arm of the Wrist
Algorithm Verification and Evaluation Study (WAVES). It is a
[targets](https://docs.ropensci.org/targets/) pipeline, organised as an
R package, that runs open-source wrist accelerometer algorithms for
moderate-to-vigorous physical activity, sedentary time and steps on raw
accelerometer data, and compares them with reference measures. New
algorithms are discussed in an issue and in the Young WAVES meetings
before they are added.

## Lifecycle

Youth-WAVES is under active development (experimental). Functions,
configuration options and outputs may change without deprecation until
the first release.

## Questions and bug reports

Please open an issue for bug reports, feature requests and questions. If
the pipeline fails, follow the instructions in [Posting GitHub
Issue](../vignettes/posting-github-issue.qmd) to name the issue and
report the target that failed.

## Fixing typos

You can fix typos, spelling mistakes, or grammatical errors in the
documentation directly using the GitHub web interface, as long as the
changes are made in the *source* file:

- `README.Rmd`, not `README.md`.
- The `.qmd` and `.Rmd` files in `vignettes/` for the instructions and
  guiding documents.
- [roxygen2 comments](https://roxygen2.r-lib.org/articles/roxygen2.html)
  in the `.R` files for function documentation.

## Bigger changes

If you want to make a bigger change, first file an issue and make sure
someone from the team agrees that it's needed. If you've found a bug,
please file an issue that illustrates the bug with a minimal
[reprex](https://www.tidyverse.org/help/#reprex). See the tidyverse
guide on [how to create a great
issue](https://code-review.tidyverse.org/issues/) for more advice.

### Pull request process

- Do not push directly to `main`. All changes go through a pull request
  (PR) and are reviewed by at least one other contributor before
  merging.

- Collaborators can clone the repository and work on a branch. External
  contributors should fork the repository and clone it onto their
  computer, e.g. with
  `usethis::create_from_github("WAVES-Collaborative/Youth-WAVES", fork = TRUE)`.

- Restore the project library with `renv::restore()`.

- Create a Git branch for your PR. We recommend using
  `usethis::pr_init("brief-description-of-change")`.

- Make your changes and check that the configuration and main pipelines
  still run with `targets::tar_make()` (see the Instructions articles in
  `vignettes/`). Commit the changes to git, and then create a PR by
  running `usethis::pr_push()`, and follow the prompts in your browser.
  The title of your PR should briefly describe the change. The body of
  your PR should contain `Fixes #issue-number`.

- Changes that are to be discussed in a Young WAVES meeting should be in
  a PR a few days before the meeting, so others have time to review and
  test them.

- If you add or remove an R package dependency, update `packages.R` and
  `renv.lock` (with `renv::snapshot()`).

- For user-facing changes, add a bullet to the top of `NEWS.md` (i.e.
  just below the first header). Follow the style described in
  <https://style.tidyverse.org/news.html>.

### Adding a new algorithm

- Before starting, contact the Young WAVES algorithm lead (currently 
  Stewart Trost, <s.trost@uq.edu.au>) to discuss whether the algorithm
  is in scope.

- Open an issue first with the reference publication and a link to the
  original code or model, and confirm that its licence allows
  open-source distribution.

- Document any pre-processing the algorithm needs (e.g. calibration,
  resampling, epoch length).

- Add the algorithm to the methods table and references in `README.Rmd`.

### Syncing with WAVES

Youth-WAVES started as a fork of
[WAVES](https://github.com/WAVES-Collaborative/WAVES), the adult
pipeline. Changes from WAVES are brought in through a dedicated PR per
sync, so they can be reviewed separately from youth-specific changes.

### Code style

- There is no enforced code style yet, and the existing code mixes
  styles (algorithms ported from their original authors keep their
  original style). For new code, use snake_case names and `<-` for
  assignment, following the tidyverse [style
  guide](https://style.tidyverse.org).

- Please don't restyle code that has nothing to do with your PR, so that
  changes are easy to review.

- Document new functions with [roxygen2](https://roxygen2.r-lib.org)
  comments, using [Markdown
  syntax](https://roxygen2.r-lib.org/articles/rd-formatting.html).

- There are no unit tests yet. Tests written with
  [testthat](https://testthat.r-lib.org) are welcome.

## Acknowledgement of contributions

Code contributors are listed in `DESCRIPTION`. New contributors are
added as contributors (`ctb`), and become authors (`aut`) when the
authors agree that their contribution warrants it. Authorship of Young
WAVES publications follows the Young WAVES authorship guidelines.

## Code of Conduct

Please note that the Youth-WAVES project is released with a [Contributor
Code of Conduct](https://github.com/WAVES-Collaborative/Youth-WAVES/blob/main/CODE_OF_CONDUCT.md). By contributing to this project
you agree to abide by its terms.
