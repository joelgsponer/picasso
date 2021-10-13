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
#' Scale_color_roche
#' @export
roche_scale_color_continuous <- function(alpha = 1, ...) {
  ggplot2::continuous_scale("colour", "roche", picasso::roche_palette_ramp(alpha = alpha), ...)
}
#' scale_colour_roche
#' @export
roche_scale_colour_continuous <- roche_scale_color_continuous
# ===============================================================================
#' Scale_fill_roche
#' @export
roche_scale_fill_continuous <- function(alpha = 1, ...) {
  ggplot2::continuous_scale("colour", "roche", picasso::roche_palette_ramp(alpha = alpha), ...)
}
# ===============================================================================
#' Scale_color_plasma
#' @export
plasma_scale_color_discrete <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("colour", "plasma", picasso::plasma_palette_discrete(alpha), ...)
}
# ===============================================================================
#' scale_colour_plasma
#' @export
plasma_scale_colour_discrete <- plasma_scale_color_discrete
# ===============================================================================
#' Scale_fill_plasma
#' @export
plasma_scale_fill_discrete <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("fill", "plasma", picasso::plasma_palette_discrete(alpha), ...)
}
# ===============================================================================
