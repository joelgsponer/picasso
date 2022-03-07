# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
random_palette <- function(n, seed = sample(1:999, 1)) {
  set.seed(seed)
  sample(
    grDevices::colors()[grep("gr(a|e)y", grDevices::colors(), invert = T)],
    n
  )
}
# =================================================
