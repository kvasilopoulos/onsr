# /dimension-search/datasets/{id}/editions/{edition}/versions/{version}/dimensions/{name}

#' Search for a Dataset
#'
#' @inheritParams ons_get
#'
#' @param name
#'
#'`[character]`. The name of dimension to perform the query. Available dimensions for
#'a specific id at `ons_dim()`.
#'
#' @param query
#'
#'`[character]`. The query.
#'
#' @return A data.frame.
#'
#' @export
ons_search <- function(id, edition = NULL, version = NULL, name = NULL, query = NULL) {
  assert_valid_id(id)
  edition <- edition %||% ons_latest_edition(id) %||% return(invisible(NULL))
  version <- version %||% ons_latest_version(id) %||% return(invisible(NULL))

  base <- build_base_request(
    `dimension-search` = EMPTY, datasets = id, editions = edition,
    versions = version, dimensions = name)
  req <- paste0(base, "?q=", query)
  res <- make_request(req)
  res %||% return(invisible(NULL))
  raw <- process_response(res)
  raw$items
}
