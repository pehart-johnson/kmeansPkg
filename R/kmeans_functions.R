#' Compute k-means clusters
#'
#' Runs k-means clustering on a numeric dataset.
#'
#' @param data A numeric data frame or matrix.
#' @param centers Number of clusters.
#' @return An object of class "kmeans".
#' @export
compute_clusters <- function(data, centers) {
  result <- stats::kmeans(data, centers)
  return(result)
}


#' Plot k-means clustering results
#'
#' Plots clustered data points and cluster centers.
#'
#' @param data A numeric data frame or matrix.
#' @param kmeans_result A kmeans object returned by compute_clusters().
#' @export
plot_clusters <- function(data, kmeans_result) {
  plot(
    data,
    col = kmeans_result$cluster,
    pch = 19
  )

  points(
    kmeans_result$centers,
    pch = 4,
    cex = 2,
    lwd = 2
  )
}
