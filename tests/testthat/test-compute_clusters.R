test_that("compute_clusters returns a kmeans object", {
  data <- iris[, 1:2]
  result <- compute_clusters(data, 3)

  expect_s3_class(result, "kmeans")
  expect_length(result$cluster, nrow(data))
})

