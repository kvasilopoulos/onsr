test_that("get_items reads every page", {
  offsets <- numeric()
  local_mocked_bindings(
    make_request = function(query, limit = NULL, offset = NULL, ...) {
      offsets <<- c(offsets, offset)
      offset
    },
    process_response = function(res) {
      ids <- seq(res + 1, min(res + 2, 5))
      list(items = data.frame(id = ids), total_count = 5)
    }
  )
  expect_equal(get_items("x")$id, 1:5)
  expect_equal(offsets, c(0, 2, 4))
})

test_that("get_items returns NULL when a request fails", {
  local_mocked_bindings(make_request = function(...) NULL)
  expect_null(get_items("x"))
})
