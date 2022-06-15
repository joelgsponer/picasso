# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
is_dark <- function(color) {
  (sum(col2rgb(color) * c(299, 587, 114)) / 1000 < 123)
}
# =================================================
