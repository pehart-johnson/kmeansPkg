test_that("plot_clusters runs without error", {
  data <- iris[, 1:2]
  km <- compute_clusters(data, 3)

  expect_no_error(plot_clusters(data, km))
})


