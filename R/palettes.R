# These all return function that take a n argmuent
# ===============================================================================
#' Roche palette
#' @export
roche_palette_discrete <- function(alpha = 1) {
  picasso::roche_colors(alpha = alpha) %>%
    unname() %>%
    scales::manual_pal()
}
# ===============================================================================
#' Palette
# @export
roche_palette_ramp <- function(colors = c("red", "white", "green"), alpha = 1) {
  colors <- purrr::map_chr(colors, ~ picasso::roche_colors(.x, alpha))
  # if only one color is given return a palette approaching white
  # but but just one before
  if (length(colors) == 1) {
    return(
      colorRampPalette(colors = c(colors, picasso::roche_colors("white", alpha)))(n + 1)[1:n]
    )
  }
  colorRampPalette(colors = colors)
}
# ===============================================================================
#' Alpha palette
#' @export
roche_palette_alpha <- function(color) {
  if (is.character(color)) {
    names_roche_colors <- names(picasso::roche_colors_rgb())
    stopifnot(color %in% names_roche_colors)
    color <- picasso::roche_colors_rgb()[[color]]
  }
  function(n) {
    f <- function(x) {
      picasso::roche_color(color, alpha = x)
    }
    alphas <- purrr::accumulate(rep(1 / n, n), sum)
    return(rev(purrr::map_chr(alphas, f)))
  }
}
# ===============================================================================
# Some viridis inspired scales and pallets
#' Plasma palette
#' @export
plasma_palette_discrete <- function(alpha = 1) {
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
# ===============================================================================
#' Roche palette
#' @export
palette_discrete_wong <- function(alpha = 1, add_black = FALSE) {
  picasso::colors_wong(alpha = alpha, add_black = add_black) %>%
    unname() %>%
    scales::manual_pal()
}
# ===============================================================================
