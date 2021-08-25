# ===============================================================================
#' Roche manual palette
#' @export
pal_roche <- function(alpha) {
  picasso::roche_colors(alpha = alpha) %>%
    unname() %>%
    scales::manual_pal()
}


#' Scale_color_roche
#' @export
scale_color_roche <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("colour", "roche", picasso::pal_roche(alpha), ...)
}
#' scale_colour_roche
#' @export
scale_colour_roche <- scale_color_roche


#' Scale_fill_roche
#' @export
scale_fill_roche <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("fill", "roche", picasso::pal_roche(alpha), ...)
}

# ===============================================================================
# Some viridis inspired scales and pallets
#' Plasma palette
#' @export
pal_plasma <- function(alpha) {
  function(n) {
    viridis::viridis(
      option = "plasma",
      begin = 0.15,
      end = 0.8,
      direction = -1,
      n = n
    ) %>%
      ggplot2::alpha(alpha)
  }
}

#' Scale_color_plasma
#' @export
scale_color_plasma <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("colour", "plasma", picasso::pal_plasma(alpha), ...)
}
#' scale_colour_plasma
#' @export
scale_colour_plasma <- scale_color_plasma


#' Scale_fill_plasma
#' @export
scale_fill_plasma <- function(alpha = 1, ...) {
  ggplot2::discrete_scale("fill", "plasma", picasso::pal_plasma(alpha), ...)
}
