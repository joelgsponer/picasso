# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
random_colors <- function(n, seed = sample(1:999, 1)) {
  set.seed(seed)
  sample(
    grDevices::colors()[grep("gr(a|e)y", grDevices::colors(), invert = T)],
    n
  )
}
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
colors_wong <- function(color = NULL, alpha = 1, add_black = TRUE) {
  colors <- c(
    black = rgb(0, 0, 0, maxColorValue = 255),
    orange = rgb(230, 159, 0, maxColorValue = 255),
    lightblue = rgb(86, 180, 233, maxColorValue = 255),
    green = rgb(0, 158, 115, maxColorValue = 255),
    yellow = rgb(240, 228, 66, maxColorValue = 255),
    blue = rgb(0, 114, 178, maxColorValue = 255),
    red = rgb(213, 94, 0, maxColorValue = 255),
    pink = rgb(204, 121, 167, maxColorValue = 255)
  )
  if (!add_black) {
    colors <- colors[2:length(colors)]
  }
  if (!is.null(color)) {
    stopifnot(color %in% names(colors))
    res <- colors[[color]]
  } else {
    res <- colors
  }
  res <- ggplot2::alpha(res, alpha)
  return(res)
}
# =================================================
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
colors_ibm <- function(color = NULL, alpha = 1) {
  colors <- c(
    "#648FFF",
    "#785EF0",
    "#DC267F",
    "#FE6101",
    "#FFB002"
  )
  return(colors)
}
# =================================================
