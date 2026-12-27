---
title: onsr
type: project
status: active
created: 2026-12-27
updated: 2026-12-27
sources: []
tags: [project, tool]
verified_commit: 3239371e8293c3f3984729a72972c78749626fad
files: [DESCRIPTION, R, .github/workflows]
---
# onsr

R package on CRAN: a client for the UK Office for National Statistics (ONS) beta API.

## Stack
R, with httr, jsonlite and readr. `data.table` and `vroom` are optional readers (option `onsr.read`). Imports: `DESCRIPTION`.

## Run and test
`devtools::load_all()`, `devtools::test()`, `devtools::check()`, `devtools::document()`. The tests need the network. CI is GitHub Actions from the r-lib/actions v2 templates (`.github/workflows/`).

## Layout
- `R/` datasets and downloads (`ons_get()`, `ons_get_obs()`), dimensions, code lists, search
- `data-raw/`, `dataset_size` a stored table of file sizes, used to warn before large downloads
- The pkgdown site is deployed to `gh-pages` by the workflow

## Pages
- [ONS API](integrations/ons-api.md): endpoints, limits and what breaks

Related: [[projects/uklr/uklr]] is the sister client for HM Land Registry. [[conventions]].
