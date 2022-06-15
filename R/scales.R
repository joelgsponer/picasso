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
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
add_x_axis <- function() {
  ggplot2::theme(
    legend.position = legend_position,
    axis.line.x = ggplot2::element_line(colour = "black", size = ggplot2::rel(1)),
    axis.line.y = ggplot2::element_blank(),
    axis.text.y = ggplot2::element_blank(),
    axis.text.x = ggplot2::element_text(size = ggplot2::rel(1)),
    axis.ticks.y = ggplot2::element_blank(),
    plot.margin = ggplot2::margin(0, 0, 0, 0, "cm"),
    axis.title.y = ggplot2::element_blank(),
    axis.title.x = ggplot2::element_blank()
  )
}
