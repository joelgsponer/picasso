# ===============================================================================
#' Roche manual palette
#' @export
roche_palette_discrete <- function(n, alpha) {
  picasso::roche_palette(alpha)(n)
}
# ===============================================================================
#' Scale_color_roche
#' @export
roche_scale_color_discrete <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("colour", "roche", picasso::roche_palette_discrete(alpha), ...)
}
#' scale_colour_roche
#' @export
roche_scale_colour_discrete <- roche_scale_color_discrete
# ===============================================================================
#' Scale_fill_roche
#' @export
roche_scale_fill_discrete <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("fill", "roche", picasso::roche_palette_discrete(alpha), ...)
}
# ===============================================================================
#' Scale_color_plasma
#' @export
scale_color_plasma_discrete <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("colour", "plasma", picasso::pal_plasma(alpha), ...)
}
#' scale_colour_plasma
#' @export
scale_colour_plasma_discrete <- scale_color_plasma_discrete

#' Scale_fill_plasma
#' @export
scale_fill_plasma <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("fill", "plasma", picasso::pal_plasma(alpha), ...)
}
