---
title: ONS API
type: concept
status: active
created: 2026-12-27
updated: 2026-12-31
sources: []
tags: [vendor, scraping]
verified_commit: 3239371e8293c3f3984729a72972c78749626fad
files: [R]
---
# ONS API

The package calls `https://api.beta.ons.gov.uk/v1`, a beta API that can change without notice.

## Auth
None. The package sends its own user agent.

## Data exchanged
JSON for metadata, CSV for whole datasets. A dataset is addressed by id, edition and version; the latest of each is looked up when not given.

## Failure modes
- List endpoints are paged: a request returns at most `limit` records (default 20, maximum 1000; a higher `limit` is a 400) and reports `total_count`. `get_items()` in `R/utils-get.R` reads every page, or `limit` records from `offset`; `ons_dim_opts()` passes the caller's `limit` and `offset` in one request up to 1000 and goes through `get_items()` above that, so `limit = Inf` gives every option.
- The API is rate limited; the README lists the limits.
- Network failures give a message and `NULL`, as CRAN asks.

## Code and docs
`make_request()` and `process_response()` are shared by every function. API docs: https://developer.ons.gov.uk/.

Related: [[projects/onsr/onsr]], [[conventions]].
