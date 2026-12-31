# onsr (development version)

* List functions now return every record. `ons_datasets()` stopped at 60
  datasets, `ons_codelists()` at 80 code lists and `ons_codes()` at 20 codes,
  so valid ids and codes were rejected.

* `ons_dim_opts(limit = Inf)` and any `limit` above 1000 now return the
  options instead of failing with HTTP 400 Bad Request.

# onsr 1.0.1

* Fix issue with file size checks.

# onsr 1.0.0

* Publish to CRAN

# onsr 0.0.0.9000

* Added a `NEWS.md` file to track changes to the package.
